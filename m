Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0314E606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 23:02:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=R6Zvkikz;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=fK1uJ1TK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6CA1A61BAD;
	Thu,  3 Dec 2026 23:02:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vcH3L2T_X9cA; Thu,  3 Dec 2026 23:02:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 184A661B62
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796338959;
	b=BnXWaDgHggUM6kWTarz2TLWJmjvtKQFcn4xNrIfPVka1S0hV1meEeZ9wqV0DSezSqJS3
	 Vonm/dQHSvwaBhfg2jj3lxyQjGKHJP3VXLwIiEUyNAwKa8JkiTS1IhX/eId7mCFm/Jm7J
	 7SnwLYWhn91BdUwOVAqW0pNSAxwqyCPtlMg+zHw/cLcOV7R2zT+KMyIOrxx7STXdfk4Fb
	 hM7jupbMALkSAim7r2FnyExiN+WpMcShIj8CjR0iLx1xQ/z1HTo7ic9iPdlAGRPcf8f3r
	 U45ujL4eqmiE+Q7oYFTzkA4Jb1q47yz6+T4St3zT7CiZsYLJqQ3AlRMBOuqyx3Q562Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796338959;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=TQuG7352MKGYgHzy0fyDMpg4DECHFnwXB/3m9bJBwPY=;
	b=HyBCO+PfTE0EXi5h2xa81bwiZVF2oynsQnVuEiqkOaVTqA+f2ayFM06s7q4N96/Ol12u
	 RXn7sYgt0APBu54D6pXW8mTlF4zvk/SGMIRmbI6X9SOpQCU4CdwGwqoaA1zvWp2ACIvKi
	 58WWFrKT9YKMOirii2Uqqb0Xdh/jJdZHEcSIGHFo+u4/EZO4iuY0kSvfzNg+/9PTTe3lj
	 b8Ljbr1242SHkDC75cr2PLSQQLvvLsKCcLjP3IrjnYwx6EvuKYmvZF4t1byCttJxTNU16
	 NhOsmJvkCdTFviQTvzvnJpPfVWtpNbZNvlqFkktc+JgbB6YCGI1Ein0B8E/1V5fnxdg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=fK1uJ1TK;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796338959;
	bh=TQuG7352MKGYgHzy0fyDMpg4DECHFnwXB/3m9bJBwPY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=R6ZvkikzjILkoI9HEwYVbzbtfvre21COh4Dj9ODN8j74wJCmJbJGnrlETJ8aiG/+p
	 uX/CW7mbgdeonJqdxeo7bN3b6NcAyaDeqbdxFZCG+GKrbaiCheVa+G/l2gtdLOZisF
	 CCehVThbcIe3/y2gzSx1aG4wYR1YWi+EP4JuF00Vez6AZuQ1wA690DhjVqWXbT+FOv
	 SBV8Ne2bSo6OfqstX5J0JxY4Vfy5aXpt9tsp77UI98KZi9IIHJ7SdZJamM2QUnZw8N
	 C1hdsLxiSUhuEndlMUodN+fO+gdcYbWBkEdAo/Q17RElKdpStLPMThk/G4urrP0G5E
	 Zef426vyeQE8Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 184A661B62;
	Thu,  3 Dec 2026 23:02:39 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 69E60932
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:02:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5B5E3616FE
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:02:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R1P4QXl4Xt9U for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 23:02:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F363F61B62
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:32::8"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:32::8;
 helo=mail-oi2-x08.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=fK1uJ1TK
Received: from mail-oi2-x08.google.com (mail-oi2-x08.google.com
 [IPv6:2607:f8b0:4864:32::8])
 by smtp3.osuosl.org (Postfix) with ESMTPS id F363F61B62
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:02:36 +0000 (UTC)
Received: by mail-oi2-x08.google.com with SMTP id
 5614622812f47-4b94bb43008so62587b6e.0
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 15:02:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796338955; x=1796943755;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=TQuG7352MKGYgHzy0fyDMpg4DECHFnwXB/3m9bJBwPY=;
 b=fK1uJ1TK8Z2OEpnjJlDTYnUTlKnurXSTjsRnwK64J4+U7/4LRr7YXIgfJ22WXmp1q+
 PeBbR8vRs/Mi1uXf2Tvc+QrG+E6ooJd1daYHhyUK7JklUCNl4IWW6JOf0x73QWZmx9IJ
 Uj4xef8kUfmCSE3s3kg3BO3Jva/dWhPgJFUyc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796338955; x=1796943755;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TQuG7352MKGYgHzy0fyDMpg4DECHFnwXB/3m9bJBwPY=;
 b=Mh643apTkBKcENNSphRyeV528SV/gwiy0EMKLG1nMixlJ9rJ5688Rbd2+jWKThIETz
 ESm6XJ6LNXwmXXOmYLkCY9O0YxmTsusi2iTyWqnx+AQjnalrIs0z23YktyZaQoCvdIoM
 S2h9cU+Ppjjh88YvZvWsHGyoLhCgVj8zlJNe53C/4m/+fWl2vXftF01Bt3bsXqOpHX9x
 T8Q+LpMNxyGfayFKn9D0wWd/Do4Py7HCyF/q7iXfB4r8jv9Q6BduCK4dTp3qr2Q7iamD
 WKSkthUTj4Hd9vf/NJV1i2d0ytkiY1MmrCHSV7yc4Na8sjf7m4mSyQHr7N5pq2vFIG7j
 VVfA==
X-Forwarded-Encrypted: i=1;
 AL+hErFq9x+umUxqYBMRtHiOMcpOO7sv87C+gPD8gTqM52GYyFL7jAU7KHucFDBJOGOBkDQbYfGZx1A=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8X3phSensKYGDJfj69/p62l6JEf+nDXP1tOanNhiQsWYlYO1U/
 YFSo9mVujqDmGb4k7ce8071SVMCpX/UfZfumGFwhUxlkOnEnKuhZvUSHEbHXer0he0w=
X-Gm-Gg: AZFdTZfaagSK5uSCdesprra6D8KaaAqznelYxGQVJVDmLXvR4cf0jmZ0wGqsJS07tFL
 9RV+AfiNIFzfofKw8QY5rGbYqclEcfMe6EBwXDShYLFudLvpwJQuMbpmau1i2PY/BCF6bIXPEXL
 tyudbTs5sf7AucAyiiEuWGNcWvny2z35024vqjlfCUfmc5mU4DkGCwF5u7zHP20SLOJKQ2z/Y/w
 OsNesi/e+A1hssf0ce+R9qjpLbrIWukHDHWnjJ4eBiyBFYcSDJTMlFqufEm1t9thBlXkr4To/F+
 Gz+MCwy2n/Ptot6BKWCWBsSOwWx2xNuHClVl13qIjN49AlRl9SDGYu7lZpTkVRQtTyiXw6vvtz2
 soEImApjlbVXSs5BSJHT6Pa0GDa0FpKohpx1UKq+NVgshCavRMR14uF/daPA8R6kpGa30/+xfIp
 qm255BWA8CUElEpfG4eQAm2hjXKrCGqct5TdVXSoM1CwmtvxN+q+RGeJwCH6PY1v5wWKXDLkwjc
 EE+lp/OqlNLhrBVfacusdjjck1Kw27Aov+f4rr+aDtSUl9bZJMEVnDVeCYZAQiFqxUlxXN9/rI8
 bZB0PxICqF/BNZSM8UddG0CS6AK7kfQ0Tl/uUMROygm1B/LMTGjKzH8ppQVNbLm8xX6F3QpnpIx
 nmwyZmZ6IoRIm1vyyoQwneq1tR98gQbgNJXLuH7t4hKkXmSgc/zBEBLHGXz4UEKJi+0LZ8u1QWE
 dOejJNWULL7aCtfd+OocWjoY+yGHutaynWfTDExRNv2z3gXbtgdGI=
X-Received: by 2002:a05:6820:c452:10b0:6be:139:c032 with SMTP id
 006d021491bc7-71bf20745c2mr91590eaf.18.1796338955299; 
 Thu, 03 Dec 2026 15:02:35 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4e3c2005e86sm85296fac.17.2026.12.03.15.02.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 15:02:34 -0800 (PST)
Date: Thu, 3 Dec 2026 17:02:32 -0600
From: Tom Rini <trini@konsulko.com>
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: Peter Robinson <pbrobinson@gmail.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 richard.henderson@linaro.org, casey.connolly@linaro.org,
 u-boot@lists.u-boot-project.org
Subject: Re: [PATCH 2/2] arm64: Add RELR relocs
Message-ID: <20261203230232.GD3176972@bill-the-cat>
References: <20261125074122.1965495-1-ilias.apalodimas@linaro.org>
 <20261125074122.1965495-2-ilias.apalodimas@linaro.org>
 <3a263d76-c2fc-4e15-9f2c-7795bb27a6e0@cherry.de>
 <CALeDE9NaEmTqxPebzYWYcyT4sYq=s+PCet0mPKuRAUtKZG3CXQ@mail.gmail.com>
 <CAC_iWjLAkaU-r1r=f30rq1iRFFJ==TrUeqJoJ29LG1Eie3cyMQ@mail.gmail.com>
 <20261127184623.GP3176972@bill-the-cat>
 <CAC_iWjLoo1vvEGd-OCH2SMpVFfvTDL2eLTwEBcPAULN6fbtR8w@mail.gmail.com>
 <20261203224236.GC3176972@bill-the-cat>
 <CAC_iWjL3m4gAuEQZ0YGrqfdizSRhdz0V7_pZqQxn470pbwDptQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="eHSAvSQs0cBkwIed"
Content-Disposition: inline
In-Reply-To: <CAC_iWjL3m4gAuEQZ0YGrqfdizSRhdz0V7_pZqQxn470pbwDptQ@mail.gmail.com>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--eHSAvSQs0cBkwIed
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 04, 2026 at 12:53:01AM +0200, Ilias Apalodimas wrote:
> On Fri, 4 Dec 2026 at 00:42, Tom Rini <trini@konsulko.com> wrote:
> >
> > On Fri, Dec 04, 2026 at 12:27:57AM +0200, Ilias Apalodimas wrote:
> > > Hi Tom
> > >
> > > On Fri, 27 Nov 2026 at 20:46, Tom Rini <trini@konsulko.com> wrote:
> > > >
> > > > On Thu, Nov 26, 2026 at 05:14:26PM +0200, Ilias Apalodimas wrote:
> > > > > Hi both
> > > > >
> > > > > On Thu, 26 Nov 2026 at 14:48, Peter Robinson <pbrobinson@gmail.co=
m> wrote:
> > > > > >
> > > > > >
> > > > > >
> > > > > > On Wed, 25 Nov 2026 at 17:20, Quentin Schulz <quentin.schulz@ch=
erry.de> wrote:
> > > > > >>
> > > > > >> Hi Ilias,
> > > > > >>
> > > > > >> On 11/25/26 8:41 AM, Ilias Apalodimas wrote:
> > > > > >> > Linking U-Boot with -pie emits an R_AARCH64_RELATIVE entry f=
or every
> > > > > >> > pointer that needs fixing up. Each Elf64_Rela entry is 24 by=
tes, so the
> > > > > >> > .rela.dyn section ends up being quite large.
> > > > > >> >
> > > > > >> > Modern toolchains support packing relative relocations in RE=
LR format
> > > > > >> > via '-z pack-relative-relocs'. Instead of offset/info/addend=
 tuples,
> > > > > >> > RELR stores a stream of 64-bit words. An even word is the li=
nk-time
> > > > > >> > address of a word to relocate and an odd word is a bitmap de=
scribing
> > > > > >> > which of the 63 words following the previous address need re=
locating.
> > > > > >> > The addend is the value already stored in the place.
> > > > > >> >
> > > > > >> > Compiling for QEMU with RELA vs RELR looks something like th=
is:
> > > > > >> >
> > > > > >> > $~ readelf -SW u-boot  | grep relr
> > > > > >> > [ 9] .relr.dyn         RELR            000000000016f970 1709=
70 000960 08   A  0   0  8
> > > > > >> > $~ readelf -SW u-boot.old  | grep rela
> > > > > >> > [ 7] .rela.dyn         RELA            0000000000115110 1161=
10 0184f8 18   A  0   0  8
> > > > > >> >
> > > > > >> > which is ~98% decrease in the space reloc entries need.
> > > > > >> >
> > > > > >> > So let's add a Kconfig option and teach U-Boot RELR.
> > > > > >> > - pass '-z pack-relative-relocs' to the linker and add .relr=
=2Edyn
> > > > > >> >    in the linker script and the objcopy'ed binary. relr.dyn =
is still
> > > > > >> >    overlayed by .bss
> > > > > >> > - skip checkarmreloc, since we now expect R_AARCH64_RELATIVE=
 entries
> > > > > >> >    to be packed in .rel*.dyn and older tools don't decode th=
em
> > > > > >> >    properly
> > > > > >> > - process .relr.dyn in pie_fixup. It's worth noting that efi=
 runtime
> > > > > >> >    relocs, due to how ld emits RELR, are now packed in .relr=
=2Edyn and
> > > > > >> >    efi_runtime_relocate() doesn't have to relocate anything.
> > > > > >> >    A sideeffect is that we can't support  SetVirtualAddressM=
ap and ConvertPointer
> > > > > >> >    for EFI, but some architectures are already ommitting thi=
s call
> > > > > >> >    (e.g Linux on arm64, openBSD doesn't call it at all). [0]
> > > > > >> > - process .relr.dyn in relocate_code(). Note that the places=
 are
> > > > > >> >    link-time addresses, so we still need the link-to-copy of=
fset to find
> > > > > >> >    them, but the stored value has already been shifted to th=
e run address
> > > > > >> >    by pie_fixup, so it needs to be adjusted by the run-to-co=
py offset
> > > > > >> >
> > > > > >> > [0] EFI runtime services relocate themselves when the OS cal=
ls
> > > > > >> > SetVirtualAddressMap, using the relocations between
> > > > > >> > __efi_runtime_rel_start and __efi_runtime_rel_stop. Those ar=
e collected
> > > > > >> > by the linker script from the .rela sections of the runtime =
code.
> > > > > >> > RELR packing, however, is done by the linker as a last step =
and all
> > > > > >> > relative relocations end up in a single .relr.dyn section fo=
r the entire
> > > > > >> > image. There's no way to emit an equivalent __efi_runtime_re=
lr_start
> > > > > >> > marker for the runtime region, or emit RELA relocations for =
the EFI
> > > > > >> > runtime, so stop advertising SetVirtualAddressMap and Conver=
tPointer
> > > > > >> > in the EFI_RT_PROPERTIES_TABLE when RELR is enabled.
> > > > > >> >
> > > > > >>
> > > > > >> 6.4% size reduction for u-boot.itb with RELR enabled on
> > > > > >> tiger-rk3588_defconfig.
> > > > > >>
> > > > > >> $ aarch64-linux-gnu-ld --version
> > > > > >> GNU ld version 2.47.20260726
> > > > > >>
> > > > > >> from Fedora 45.
> > > > > >>
> > > > > >> I reached U-Boot proper CLI, which I have been told is suffici=
ent to
> > > > > >> test this series, so:
> > > > > >
> > > > > >
> > > > > > I agree with enabling this by default, it should be opt out if =
there's issues.
> > > > > >
> > > > > > Looking at various default toolchains across distros (thanks Cl=
aude) Ubuntu 22.04 LTS has gcc11/binutils 2.38, RHEL 9 is gcc11/binutils 2.=
35.2, Debian 12 is gcc12.2/binutils 2.40
> > > > > >
> > > > > > All have options for later versions so I think we should be fin=
e to enable by default and error if the toolchain isn't new enough. The rea=
lity is a lot of users will be using old U-Boot if they're on ancient distr=
os anyway.
> > > > > >
> > > > > >>
> > > > > >> suggestion: make this transparent to the user
> > > > > >>
> > > > > >> We've talked about this in private but wanted to put it in wri=
ting so
> > > > > >> it's available on the mailing list archive. I think it makes m=
ore sense
> > > > > >> to always enable the option (if it's safe!), if the linker sup=
ports it.
> > > > > >> According to
> > > > > >> https://rfc.archlinux.page/0023-pack-relative-relocs/#motivati=
on, that
> > > > > >> is GNU ld 2.36 and LLVM 15. We can use the same mechanism as i=
n the
> > > > > >> kernel, c.f. CC_HAS_UBSAN_BOUNDS_STRICT with def_bool
> > > > > >> $(cc-option,-fsanitize=3Dbounds-strict).
> > > > >
> > > > > I don't think that's a good idea. You turn on an option that prom=
ises
> > > > > to reduce the binary size. You compile but bercause you now made =
the
> > > > > linker flags conditional the end user finds an *identical* binary
> > > > > after enabling the option. I prefer breaking the build so users
> > > > > understand that this relies on a newer linker. Whether they can u=
pdate
> > > > > it or not should not be our problem.
> > > >
> > > > So, we should be doing depends on LD_HAS_RELR_SUPPORT in the new op=
tions
> > > > and LD_HAS_RELR_SUPPORT is def_bool ..., and then the new option ca=
n be
> > > > default y.
> > >
> > > Ok, I can change thayt
> > >
> > > >
> > > > > >> What I don't like about it is that if it's default off, nobody=
 will turn
> > > > > >> it on. If it's on and we force the option like in this patch, =
then
> > > > > >> builds will fail on older toolchains. I bet most people don't =
know where
> > > > > >> to get a newer toolchain than the one they have from their dis=
tro, or
> > > > > >> how to install it so lots of headaches for people I guess. If =
we stay
> > > > > >> with this solution here, is there a way to tell the user how t=
o fix it
> > > > > >> (either via a Make message, or at least a comment next to the =
places
> > > > > >> where we set the flag?)
> > > > >
> > > > > There should be enough explanation in the commit message and Kcon=
fig
> > > > > option why this is not enabled by default.
> > > > > TL;DR there are implications wrt to EFI if you enable RELR that d=
o not
> > > > > affect Linux for arm64, but Linux is not the only OS we boot. Sin=
ce we
> > > > > have it documented, I'd rather leave the option off, at least til=
l the
> > > > > EFI implications are gone.
> > > >
> > > > Are the EFI implications something we can / will resolve, or should=
 we
> > > > be asking the other OSes?
> > >
> > > We can but it requires many more changes in the EFI subsystem.
> > >
> > > >  Or, since the BSD folks do make it easy enough
> > > > to try them out, should the pushback be on you to fire up an instal=
ler
> > > > image or two? Or... is this something that won't blow up immediatel=
y and
> > > > rather you'd have to do some non-trivial testing to confirm?
> > >
> > > In theory (if the OS isn't buggy), nothing will blow up. When RELR is
> > > enabled SetVirtualAddressMap is marked as unsupported. So worst case
> > > is the OS will end up running without them. OS'es that avoid calling
> > > it, just map RT servives 1:1 already and work fine
> >
> > It sounds like we should document the needed EFI change then, but not
> > proactively do it?
>=20
> Sure, but where? In the commit message? docs?

How about doc/api/efi.rst ? But..

>=20
> > But to try and be clearer, is it easy to test at
> > run-time (in the OS) or a quick grep around the kernel sources, if say a
> > BSD is relying on SetVirtualAddressMap being supported, today?
>=20
> From memory, openBSD doesn't, but FreeBSD does. I can double check
> tomorrow, but that was the main reason I wanted the feature to be opt
> in for now.

Ah, OK. So some FOSS OSes do need it. OK, yes. Is it a lot of work
that's needed, or just a bit more sit down and do it work? April and
it's merge window are still not close.

--=20
Tom

--eHSAvSQs0cBkwIed
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaxH1BAAKCRAr4qD1Cr/k
ClpyAQDkqjJnSo+Mx/VQ05lIJfGIKhbWTzFi/VzZLseRWsKmcwEA8vn84A9tcgFK
IDXMxKLopVA7+UeI+PQH4wu1bVsiUws=
=BYpB
-----END PGP SIGNATURE-----

--eHSAvSQs0cBkwIed--
