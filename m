Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A622606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 16:40:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=le+JP4iu;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=MOiDA/RP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AD57486073;
	Fri,  4 Dec 2026 16:40:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zUSmif72TeEp; Fri,  4 Dec 2026 16:40:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8415186040
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796402433;
	b=LRPLzCdqmrY91MQhGnxALBgSof+7qRoyxoH/XWuytesHxRlpfPNYBzf+upVvkRL3/DDT
	 VBWxUwgfydoGZRNtCPM2uDu1nrKwImwXO3WC3xyOQTm39q8hJILQm8rbBdbhnjGxruq6k
	 wIj5pkqX6fM1fsiGuvTL88J2cxQ29zBTch7q1TluUG1BcVMWw+TNnnOdxqcH4S2Xa5ega
	 oOMf9PDucuHyko2k0nKhxz/GGmLxhAcnSuSb3PBb5o68YHrfAiA5hLE3JOQdcM01BjH+3
	 vKrb2BCV547CqYrrf2lzAnNkim2d9BvUMPT1Rm6dXgos5qB8fzFCTLW6dl4WSM0tckg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796402433;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=nIRjB2WteSeP/aAiuXZFjx8Ffrbb8zKw/lo2CZV/IVY=;
	b=bPL5qvXBeyOI8nWknaw69uT96IRP9u8ND0zFLmgtVwN20P6z+Q4UJYKPUZUWktrGcP57
	 NNeaoWzfKL46IrfGFCxfQSDYXaTnkNtpozzBUfMfMlZZsI3EQsg9GPpuFZ1dlKcc/SHdA
	 NByFTGz4Yzo0xaxXh8Rsp5C6vMiJeBxtnxj6RZoDLWx5FkKwlZfhD1wDrQra2GmKRDc7o
	 7lXkIQ7mL07a9ul2wDnMtH9QxSWsK/5972B/S4Xf+zK3hcNscjdoYH57QJYyUzQeJFKp0
	 hiK185lye14csGI+FWQmQyuRlVZrXGspPzbqxzzPM7C4dDqURohyB6IyPnMLGITkH5Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796402433;
	bh=nIRjB2WteSeP/aAiuXZFjx8Ffrbb8zKw/lo2CZV/IVY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=le+JP4iuytyy/JB6MExRiyIIXLGW7QIqPN5wB26Lf/+OokZkjZCaQIn1VGGitFyiS
	 EvxEnyZSH+M2MwFrdbOyXpsNHwRkB6fzKpbp7EYaMk490ZrdNnH6fwJ9AyMU1D6lnK
	 S1bhLC9OtWvjFo+AOGOFIocZdw9taWbiHUqhOsKyriW0Wk2V1CDqahyRiPVmWKNF+F
	 VMnh4nzdyAHslmNXX1aYlzBZGKjFcFJJ+eXvScd/3OQxBgiGEs+tzgj0Yq06v+aTwh
	 DMRIEtZTVFxTznBbfuTHiNseZWvoOOZmFSPMh+5A9neK3wrT0bkSNWkaCxVeXHlLQe
	 VyoGBfA5ZtMzA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8415186040;
	Fri,  4 Dec 2026 16:40:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id EB91D9BA
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 16:40:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D1AE940E94
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 16:40:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7LBKdEy7F7dF for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 16:40:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8C16440E93
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::631"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::631; helo=mail-ej1-x631.google.com;
 envelope-from=alchark@flipper.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=flipper.net
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256
 header.s=google header.b=MOiDA/RP
Received: from mail-ej1-x631.google.com (mail-ej1-x631.google.com
 [IPv6:2a00:1450:4864:20::631])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8C16440E93
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 16:40:29 +0000 (UTC)
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-c50e26763a4so197736266b.1
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 08:40:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1796402428; x=1797007228;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nIRjB2WteSeP/aAiuXZFjx8Ffrbb8zKw/lo2CZV/IVY=;
 b=MOiDA/RP3JSaSh854fSqEudFa45swWBRgbw8Qe+UlCnGRwnXMiJIEp/RD25QDWbJ3w
 ByLlD+HAhAshT5YW+5y3yttsuMe/2Zw87O0a3GKtdoxTvU3EmOVZ1EOCRSO0thDcA82e
 DKwKUGt/PVIWDYMp+gezP+HbBggKkyKP3NLzkzkj+7ivZsZafZawlheg9dzuFzL1P9s5
 hVX+BcnUMFRCNTYbCo5SjjSfAkrAGly4fcD3po+reu1tJaARa+FR0f4Uzn910iOPib1d
 sqJBT1ORZN7Zj2vwA+oXWHUjpqBnkY7mPhmdxmu50FWlsKuueMPuvsHAWFL1iiXvi4jH
 yK6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796402428; x=1797007228;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nIRjB2WteSeP/aAiuXZFjx8Ffrbb8zKw/lo2CZV/IVY=;
 b=n+lCZn6lCkFgYIpKzJms0rAfnUYCgSwD3FtfHaAZOGEtE1rf0xMFYezO61vTcSw7km
 rcvTJESJUIEyTN8qVOEQxBQIpSlTF549jqI0ePjxXkynt/6k1owhYwRlh7tM6sUoP5c9
 jJ0GJrSPoWxTUe65+FHQtIRzBKel5rTwIzcEUSC3V4gZoFLKJqAYzaYyWDpMIEb21PO5
 +10HSdnJ/ElFjx6WBcrbPY+bm8D4yem8AqeOLIFH65FhaCI+oNcs41TcayLCabJJmxhr
 bjzW6scPhUxPvPtfXbqb4NLISEgwihis5xNRswiH3f/RWOmaT0SznZTxCcWLkG7K7tj8
 U7ig==
X-Forwarded-Encrypted: i=1;
 AL+hErEVGdKdQXpOCBNA3q7rvlBsEHbzBl9pEMvlhOwgFgF8qqtDGyK8kS+BC5sXRnI4WATDz54dQRQ=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/CVK4PQX+AwQELr0YzKyTES2e/oHBpEYR1WI9jM64+mOmA3zLR
 iBkOJVXopsl3eHa8/jR99MAwhkjHOYjwDJw3uTsdY2Qp59pkd5BVXltMXt6/m5lyxFB1+oKVS/b
 3U23ADsnvjqrTlX3EM0ai0gEnpprqOpGNHgpSL4Z1iA==
X-Gm-Gg: AZFdTZfKVlYAWtudQqClJf+YpojIOzEmGcP0DClA6muvo2bdiZjTQPECchBmzZ9xGVZ
 cSgqOY5LpBTp9ufzPC4HzEmsgreaS8D+PLWvIeuzm/0Q7OCBXIih6Eb6mkmnssSgzpheJAZj81p
 3xmarM0JuBlHkC+Itktm479yLBNW4cdD3LGAs6GN4sHd7kkhCfKIeKsADZHYZnVxCNWbSikOqz6
 OMR7rSfOlBdSHwc5kDZBu/vn9TV0zdaOt7IsciewkfaIHd+UtUm4ytmxvt9hqr+XIOt1qCRCmUZ
 cAnqEqGueSejB5m+8fJlz0SeBNCcuVVEzU+iAvcaMSwAD60u+zmxu/tOscNPSI3LKVfucoivmko
 cqikuchdy5S4zsXlN27dSWaKeVDeeNrq2J2aqZKXRdyEY7jgt958Vm+mFqFOv6iJkqwWm
X-Received: by 2002:a17:907:2d8e:b0:c2e:350b:7220 with SMTP id
 a640c23a62f3a-c52621cab0bmr181507266b.9.1796402428023; Fri, 04 Dec 2026
 08:40:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261023-rk3576-load-addr-v2-0-d2a42a1e90df@flipper.net>
 <CAKTNdwFiLosr+8DiXpsvLkVu77hgGC1VUcmBbcp9CGCK58qAnw@mail.gmail.com>
 <CAKTNdwG_6TOtGhgm7TbfLT=wf9HU76acdGzvGLABgXAKeQ+mvQ@mail.gmail.com>
In-Reply-To: <CAKTNdwG_6TOtGhgm7TbfLT=wf9HU76acdGzvGLABgXAKeQ+mvQ@mail.gmail.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 4 Dec 2026 20:40:17 +0400
X-Gm-Features: Aa3M54pqj2xPftcb-d3ebnVFpxYfUpCqofQFCwSwJJdiPGjZEGOMUX7qyHrwUZ4
Message-ID: <CAKTNdwGxsfn3jE+Bp87p5nai+aSFsAiEC_3HvcBnPWNx7OGN-Q@mail.gmail.com>
Subject: Re: [PATCH v2 0/3] rockchip: Use one memory layout for the default
 load addresses
To: Jonas Karlman <jonas@kwiboo.se>, u-boot@lists.u-boot-project.org, 
 Quentin Schulz <u-boot@0leil.net>, Quentin Schulz <quentin.schulz@cherry.de>
Cc: Tom Rini <trini@konsulko.com>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Quentin,

On Sun, Nov 22, 2026 at 10:27=E2=80=AFPM Alexey Charkov <alchark@flipper.ne=
t> wrote:
>
> On Mon, Nov 9, 2026 at 6:10=E2=80=AFPM Alexey Charkov <alchark@flipper.ne=
t> wrote:
> >
> > On Fri, Oct 23, 2026 at 6:36=E2=80=AFPM Alexey Charkov <alchark@flipper=
.net> wrote:
> > >
> > > v1 moved SYS_LOAD_ADDR on RK3576 only. As Jonas pointed out, the othe=
r
> > > SoCs using ROCKCHIP_COMMON_STACK_ADDR share the same DRAM layout, so =
this
> > > version gives all of them a common SYS_LOAD_ADDR default, and applies=
 the
> > > same treatment to the default environment, which so far came in three
> > > different variants.
> > >
> > > The resulting layout, as offsets from the start of DRAM:
> > >
> > >   0x00000000  SPL, then TF-A from 0x40000 (first 2 MiB reserved)
> > >   0x00200000  SPL: RAM boot FIT (SPL_LOAD_FIT_ADDRESS)
> > >               U-Boot: scriptaddr, pxefile_addr_r, fdt_addr_r,
> > >                       fdtoverlay_addr_r
> > >   0x00600000  U-Boot: kernel_addr_r
> > >   0x00800000  SPL: U-Boot proper (TEXT_BASE)
> > >   0x03b00000  SPL: stack, heap and BSS, up to 0x03f88000
> > >   0x04000000  SYS_LOAD_ADDR (SPL staging buffer, U-Boot loadaddr)
> > >   0x05000000  U-Boot: ramdisk_addr_r
> > >   0x0b000000  U-Boot: kernel_comp_addr_r
> > >
> > > SPL stages the data of a GZIP or LZMA compressed FIT image at
> > > SYS_LOAD_ADDR before unpacking it. On PX30, RK3328 and RK3399 the old
> > > 0x800800 has sat inside U-Boot proper since TEXT_BASE moved to 8 MiB,=
 so
> > > enabling SPL_GZIP or SPL_LZMA there makes SPL unpack U-Boot over its =
own
> > > input. Elsewhere, the old values cap a RAM boot FIT at 6-10 MiB. 64 M=
iB
> > > is the first round address above SPL's own memory, which already caps=
 a
> > > RAM boot FIT at some 57 MiB, and still leaves room to stage into on R=
K3506
> > > boards with 128 MiB of DRAM.
> > >
> > > The environment layout keeps everything up to the ramdisk below U-Boo=
t
> > > proper relocated to the top of 128 MiB of DRAM, and keeps loadaddr ou=
t of
> > > the windows the other addresses need. On larger boards that trades so=
me
> > > headroom: 74 MiB for the kernel in bootstd flows, which never use
> > > loadaddr, and 96 MiB for the ramdisk, where most SoCs had 128 MiB and
> > > unlimited respectively. As far as I can tell, this is the only way to
> > > make the layout uniform across every board with the common memory
> > > layout, the small RK3506 ones included. I'd like to follow up with an=
 RFC
> > > series that sizes the load windows at runtime from the available DRAM=
,
> > > so that boards with more memory can again afford larger images.
> > >
> > > OP-TEE, when present, is a FIT loadable that SPL places at its link
> > > address: 768 MiB into DRAM for upstream OP-TEE, clear of everything a=
bove,
> > > and 132 MiB for the rkbin binaries, which the default environment doe=
s not
> > > account for, as before. The SPL staging buffer cannot reach either, s=
ince
> > > in the FITs binman generates the only compressed image, U-Boot proper=
 (or
> > > the kernel, with the Falcon mode series [1]), loads before any TEE.
> > >
> > > Tested with buildman on all 156 Rockchip boards, and on Flipper One r=
ev.
> > > F0B1C2 and F0B0C1 (RK3576), RAM booting from maskrom: BLS boot of a
> > > compressed kernel through booti, a zstd compressed U-Boot proper, and
> > > Falcon mode [1] with a zstd compressed kernel, both staged at
> > > SYS_LOAD_ADDR.
> > >
> > > CI for this series: https://git.u-boot-project.org/u-boot/contributor=
s/alchark/u-boot/-/pipelines/1708
> > >
> > > [1] https://patch.msgid.link/20260731-atf-falcon-v2-0-acb97c172993@fl=
ipper.net
> > >
> > > Signed-off-by: Alexey Charkov <alchark@flipper.net>
> > > ---
> > > Changes in v2:
> > > - Set SYS_LOAD_ADDR from a Kconfig default for every SoC with the com=
mon
> > >   memory layout, instead of in each defconfig (Jonas)
> > > - Move it to 64 MiB into DRAM (0x44000000 on RK3576, was 0x48000000)
> > > - Add a shared default env memory layout for the same SoCs
> > > - Link to v1: https://patch.msgid.link/20261021-rk3576-load-addr-v1-1=
-2b38b39044ac@flipper.net
> > >
> > > ---
> > > Alexey Charkov (3):
> > >       rockchip: Use a common SYS_LOAD_ADDR clear of SPL and the RAM b=
oot FIT
> > >       rockchip: Define the env memory layout before rockchip-common.h
> > >       rockchip: Share one default env memory layout between common-st=
ack SoCs
> >
> > Quentin, could you please give this series a look? It touches quite a
> > few files, so it would be great to have it merged (if it looks okay)
> > to minimize future conflicts.
> >
> > Jonas, your thoughts would be very much appreciated, too, given your
> > extensive experience with all the different Rockchip SoCs.
>
> Gentle ping. It's been a month with no reaction to this series, and it
> would be great to get merged in order to unblock the other updates
> I've been doing, starting with SPL decompression. As it is, a lot of
> boards would fail to boot with decompression enabled due to overlaps
> in the memory layout, which this series removes.

Another gentle ping :) WDYT?

I'd like to get this merged first before I rework my decompression and
Falcon mode series on top - that would reduce the churn somewhat.

Best regards,
Alexey
