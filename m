Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8699C606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 18:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vj+yDzyn;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=Ud1YqSBV
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5C0F940470;
	Tue,  8 Dec 2026 18:18:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HHQNLP8fwrl9; Tue,  8 Dec 2026 18:18:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8C5AF40474
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796753902;
	b=FNDC9jaDjVq9sbcekwl1juqn7slOokzjLuKkJmchA2OiUmiK9OshjrhK5wH20CO5UmGc
	 oME47Othpi0+/4hZ4FXtqswmC6csKW5hcu1sb85IaOCmi5Mik2hR3fZQVNPrWpTDPQWqL
	 nfqHmUIrE72fZyOZeajDXkO+IQtx1YMsQ/cGHslhmP0UQ2NaCEubSKvYScSs54yGE1SFb
	 zo6QSUEvdMvpSpo5Z0U1uOl80sl+4suGrP+jYqeVaXo9eQSvF8S1/8HQLH0N+Z5X9qNGX
	 SAKfW9Ips+Qx2SOiB0wLdFZ3icB06eSdj8hFWSqXYKw45BguLLw4DU/ibDqAySejnbA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796753902;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=93+hARPppcjtgzFq05/lj3J+F+ft198FmLzdD0z6Bsc=;
	b=rUW9i0SCJtOHJnkc7yG2UZxH+YoK9qDQ5umop3DzuFRg64ntR50rSOgmJq8TbY+ihl56
	 UAQxZ5LSQywVpnfHseE9d8nj+7L1c9caIwQ0y9ptkZ+S5QW3MqEOzLUa8CFTHuDGQdiWA
	 TQIGbjv9f0hI1BC6dPUkw6zMq1esu5he+hUxBuYIiisOZw5KH8EOosTHusZf7oAZItykB
	 a7/AE01fkJox4tK9Bcijuz9SoHiwOBnNhhRErcNpqlgdNJX3+ZVH7wXqeqfrcQijba3dZ
	 VKnFFZGn80MDS+UwjWrzJzDjz1litZVgN/ta9zl+iw1gM55mOsmeyRckZkDN/2nXkSw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=oss.tenstorrent.com;
	dkim=pass header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=Ud1YqSBV;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796753902;
	bh=93+hARPppcjtgzFq05/lj3J+F+ft198FmLzdD0z6Bsc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vj+yDzyn2KAl95F4Qi7w+yPg/NyNFuCq1VhRfa2E2tv1BcADTxskliF+a/YY3O4DS
	 zoZsvdq2jEag63TODBgvkg0ttLcBOWd703Ly1tcOal8LWXlklpcD8uOfDcDn4cltIi
	 dT7s6jiMK4klbrc4wQSoAe3hLJVQLuBNIHGEjR67wIIY9ydfkDT1erX8ooHsiacXTc
	 XKzWLV1NxAsT8dE1B7iGhvBWp5KYo4XyiISm47YQgiy+9IVol4tPoFfEqxQ8Hu7eRZ
	 DdXTEbbdHi4sTwCiUjx1iabkRPooqJjTZeLERIB2xhRokgmpFwBwJXOxVWhQH3maUw
	 qKNsRcdtMpRTA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8C5AF40474;
	Tue,  8 Dec 2026 18:18:22 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id ADEA625C
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 18:18:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AB73640470
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 18:18:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TPRB22kk1zoM for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 18:18:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9C4A5406FB
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b129"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b129; helo=mail-yx1-xb129.google.com;
 envelope-from=asrinivasan@tenstorrent.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=oss.tenstorrent.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=tenstorrent.com header.i=@tenstorrent.com
 header.a=rsa-sha256 header.s=google header.b=Ud1YqSBV
Received: from mail-yx1-xb129.google.com (mail-yx1-xb129.google.com
 [IPv6:2607:f8b0:4864:20::b129])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9C4A5406FB
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 18:18:18 +0000 (UTC)
Received: by mail-yx1-xb129.google.com with SMTP id
 956f58d0204a3-67dc7eb1442so145809d50.0
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 10:18:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796753897; x=1797358697;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=93+hARPppcjtgzFq05/lj3J+F+ft198FmLzdD0z6Bsc=;
 b=Ud1YqSBVGSqFwb9C+EmY/SL/J9S5K5lkltsYM19C+z6G/gRi6hzAYFtBTpceNIfe1y
 NDXq+EqjptxMCxG++uulsjRQRdGsBfmRzawBeXQuzWdy9Yf6AsIee4o//f0RUjZlP+LU
 8tI5pAGEumpaXmhI4/NMh/M3cNYYGHUCpMheynhEoWbJDdlc/FOieqMtTidmoySGqwDQ
 2HIcolUmK3alp6QmEnXCj6JrRaF6cwqsXISEA0ZRbqyfx3i59MNmXkKOOlm+zslk9bZM
 tdXwyM+BxR7utrMrFffXPGCpYQhb6gWGVpWQ17ncXSNBKq8nc0PhOG1P7zS5eDrh/Nnc
 W5AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796753897; x=1797358697;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=93+hARPppcjtgzFq05/lj3J+F+ft198FmLzdD0z6Bsc=;
 b=JhUJtXKtqCp9rOfg80XTpAP6AcpRtXnn7cM1HcovHIkySMWLPCml0MW3zpI4LzdrBE
 cibe7016xV6S/KTJaVQXNSWt4KImanSTRr3gdc5v3Ac2tRcYuWjfidzBnJ4l/vxqZusP
 iIXcUU/JJZwmsGizTJdmQrFJ4J7wa/kQQZot0AKyTdEaU1OhCof84Jvuma1OIuvZ9AOm
 pAhAUIlSkgGBihxZ4u8OnvlkK5uf2ffMYGYAMGczahBZ4lFQ98tTwlkk8szvP+BtiJob
 ZJK8k0hhWTTou4DspPFuo66xP4m2iqN+tOEmNZHlugFEMMP46rZv0jUJfFfyxz6hmUuH
 o0NQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGCsnfy+GUvLvzCVVc+OUl+su07BefKgv5mfaJ6q32WRuNSf3HhMpMtx6hsrUonobLJZy1Pl08=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGeRHbK2qjR3wrTyWrTpmxGZSMgwiegOtZVNilOr0U7FNuHfDRR
 hL5DyH/1fFF6dKJiU7yDbNANaxcKTm+H3m7GFLDCRRjZSHHjJkgNMpqLlguECoEZo2AtJVItTPO
 i+OLdvWSGBDsrYqaIvXejoYY819CVaQr3b/LA6WCUag==
X-Gm-Gg: AZFdTZfY+1Wp6pv8HSo/aPiIdfPYi48TG8uMuL0bobhZie8PEfznlClPCt+vkejmvWh
 vcBq0ou8yLTcQLoymIMxZENqrC26BF+bHlAcI8g0MHURwMYmAFUXVtnkXL3xeDVEF1ItnpRMGHQ
 Zh2fE0tecnZR3ykMAvcTj6s/nOaW0AqR9EtHB8UYhjRUNT98lUshh2GQqDRchlx2JbnCr4cyyTY
 O8y9+/4misl1EdesRQFufliWPPE6wI5wFytykHnAMIruAa+JQ3yPWvMb+P7pWR+jz2E2W04zKow
 EVu61cwj2t/ldBYBCdsn7g+43il/N0fg/M62MERdCNj1c02rOLovrw+mHItGDwvbKb2m6p5+h+l
 HZQEwGUbPVeZ4CAQGsAR9axBJkvAOtQtAN+uzLzuoLg2nCfYUholLCeNHN1Niho8FS3Y=
X-Received: by 2002:a05:690e:4501:10b0:67d:b6db:e64e with SMTP id
 956f58d0204a3-67f6ec99450mr4540540d50.44.1796753897021; Tue, 08 Dec 2026
 10:18:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203-mimsic_maplic_fixup-v4-1-41acf30f9b68@oss.tenstorrent.com>
 <c8bd8b8a-b0cc-4a87-989d-e8007874620e@freeshell.de>
 <CAEev2e8xUBzS8_9xCvz+AVXkQ8cGBUOWptddEgcMhQ8cHbfwnw@mail.gmail.com>
 <a238eba0-31aa-4fe3-aead-7aae70de0e18@freeshell.de> <axSIAmcUDCZXGkNU@pie>
 <CAEev2e8Na3WKb0ELQjDgOL94NaX8TPwoWGC9dcVksWL-SZXZHg@mail.gmail.com>
 <axhCXZ0-6J4C4Pq2@pie>
In-Reply-To: <axhCXZ0-6J4C4Pq2@pie>
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 8 Dec 2026 12:18:04 -0600
X-Gm-Features: Aa3M54rieL_8xeL8EDAc9q8HVxKCwsqThNTtxdJVS9H3J7x-tyXdf-LvPD43rVA
Message-ID: <CAEev2e_aPFvJrypgAx-qLK_HEvNcd19eaii24uuZSYYR_bKPxA@mail.gmail.com>
Subject: Re: [PATCH v4] riscv: Mark M-IMSIC and M-APLIC nodes as reserved in
 DT passed to next stage in S mode
To: Yao Zi <me@ziyao.cc>
Cc: E Shattow <e@freeshell.de>, u-boot@lists.u-boot-project.org, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Tom Rini <trini@konsulko.com>, Troy Mitchell <troy.mitchell@linux.spacemit.com>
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yao,

On Tue, Dec 8, 2026 at 11:48=E2=80=AFAM Yao Zi <me@ziyao.cc> wrote:
>
> On Tue, Dec 08, 2026 at 08:45:47AM -0600, Anirudh Srinivasan wrote:
> > Hi Yao,
> >
> > On Sat, Dec 5, 2026 at 3:54=E2=80=AFPM Yao Zi <me@ziyao.cc> wrote:
> > >
> > > > I would like an explicit opt-in / opt-out strategy for the M-mode <=
=3D>
> > > > S-mode Fdt fix-up. A compile-time option is fine, here, and to make=
 this
> > > > implicit for all RISC-V makes sense to me unless disabled explicitl=
y
> > > > with "=3Dn".... something so it appears in the .config but that it =
is a
> > > > sensible default so we don't require an opt-in. Presumably this is =
only
> > > > applicable to RISC-V platform?
> > >
> > > It makes sense to have a configurable option, but it should probably =
be
> > > off by default. At the time of writing, we don't have a lot of RISC-V
> > > SoCs implementing IMSIC/APLIC. AFAIK all in-tree RISC-V platforms exc=
ept
> > > SpacemiT K3 don't require this fixup, so disabling it by default woul=
d
> > > avoid increase their binary size while keeping the code change minima=
l.
> >
> > This is required for K3, Atlantis and all future RVA23 SoCs, and I'm
> > hoping there will be many more of those. This should be enabled by
> > default.
>
> I don't think RVA23 requires Smaia/Ssaia in anyway.

You're right, but every RVA23 CPU design in SIlicon/IP form I'm aware
of has implemented AIA.

>
> For now, we have roughly ten RISC-V platforms in U-Boot tree, and only
> K3 requires this fixup. Thus to me it makes sense to only enable it for
> platforms requiring it to minimize the changes. We could make it enabled
> by default in the future when it becomes popular in practice.
>
> Let's stop bikeshedding here, the only change I'd insist to request is
> to introduce a Kconfig option for this feature. The default value
> depends on you, but please avoid increasing the binary sizes on other
> platforms.

Okay, I'll implement it like this. I'll call the symbol
CONFIG_RISCV_AIA_FDT_FIXUP (CONFIG_RISCV_MIMSIC_MAPLIC_FDT_FIXUP is
just too long) and leave it disabled by default.

>
> > Regards
> > Anirudh Srinivasan
>
> --
> Thanks,
> Yao Zi
>
> Meow-mrrp-mrow, I'm a cat.
