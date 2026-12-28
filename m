Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D455D606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 15:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GBY+GKEx;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=b35oFuDK
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9F8A740470;
	Mon, 28 Dec 2026 15:48:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B-M5SQ-toD_N; Mon, 28 Dec 2026 15:48:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 726DD40471
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798472909;
	b=BnKiNKUa94Ci6IW1FEL7rRepnGCNUa8XottGKYcoeGO1FpEdTorNBunddDGmO4iSUMna
	 5q1Hdg/GdBv90M5W6KRI3bsq+aHqzNUotDLsH2rqm/3K4Y2M4BV1TNFUwNm5hkfRg77Yn
	 Alqd5+kiEXG4PyNzzQLmNlVAqb4syzKdx+j56Zuz3cpt4gRN+5zr3hR3i00E31MPrk9jn
	 VqphCc8/3hmllGswj7LvfBsGIMqCJ0zXD8iHAnVZy2mle/DW6o/WnAB6SlAXS+8MWcXVB
	 vK2eMaeM3xRtPwKqYe2C0XJwsC6akrnWAZfnSlgnlaAic1PE4Fh1C6xACvC5wllbrOA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798472909;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=KFLAASxBOJ0TIIkZ6FGUOjs/bufwxnIoP0nCeGXXU0Y=;
	b=U0UDu45pw18V6BLEY160rLhnATHDnnsSJoXacuQUmA4PPs9uwIi/CbAa+QbmWFF7iMly
	 8t8/mHjyyUesS14VCYBedhznxDHHPh69q180pmY1VGciyNDwULdDB90Lt2EDsx5PvDzeI
	 Xrt7Wl3n1hiKTwQFIjqJYa1zsi1GqIwl1ADnVehqpRbhoJMYsgJqYVQPa18rCR1iwjpjw
	 Iw5VbCbGexa4g2aU0YMjoXfCHob8tbiSalHMeyeg0q7K6deudkyGdw3m77jKDoYM5jtnz
	 OUtwoncKHuph28gP4+cxFQ7K19fdslRZY8lw6UEq5eUgVmzv3mCuyuDHcoUaq+SBfXQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798472909;
	bh=KFLAASxBOJ0TIIkZ6FGUOjs/bufwxnIoP0nCeGXXU0Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GBY+GKExEzZnBCFeVuhnoFwX4Low2nsW5n/ydGIoUqDUGhjUW72UnivQh5Sr2bfGM
	 pCgVLDPR0BrTcR0nj189ftYv/M+NG88msZoqD6tcbolqI0qsr/YIAmY/ejMQ0RoetO
	 m+pvOw+wtYLlnkVPW+jq59sGbvNuIPOgo7wb2MKKXqQG+jBpPW3aScvHRbiL2MKJAN
	 aDvy/+hX+2RQG8BdEC7c862/SZswiQS9jp/x02+5uttSEjAACpqmMV977yTONmzTo/
	 31yfbEn4D5hqTBViH/QNp8dKHKxYZfrU7j18xbnKWMYjPp2wkncgX85G0ZXxpeiBY4
	 Z37krxDJSX1lg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 726DD40471;
	Mon, 28 Dec 2026 15:48:29 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A8B623C4
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 15:48:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8ED2080881
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 15:48:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id arNU21soOVfc for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 15:48:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7E385807A6
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c31"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c31; helo=mail-oo1-xc31.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=b35oFuDK
Received: from mail-oo1-xc31.google.com (mail-oo1-xc31.google.com
 [IPv6:2607:f8b0:4864:20::c31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7E385807A6
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 15:48:24 +0000 (UTC)
Received: by mail-oo1-xc31.google.com with SMTP id
 006d021491bc7-71e022635e7so2742143eaf.2
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 07:48:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798472904; x=1799077704;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=KFLAASxBOJ0TIIkZ6FGUOjs/bufwxnIoP0nCeGXXU0Y=;
 b=b35oFuDKegb6Heqmgsefd61nxU5ZGiR61VUO9ZoMGEhL11doCCbpXBJrVEdXhax8Qr
 Irgpxa1ADzmWM8HbmRKUFu5bCes07iaagpqV9mtz0/hljacFNjR3TsVjMgMe0ZN39MKj
 PsmoSAEp11ijTs/Wa2lgRUgRAUmOmppPar588=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798472904; x=1799077704;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=KFLAASxBOJ0TIIkZ6FGUOjs/bufwxnIoP0nCeGXXU0Y=;
 b=eZYC330iMPfF38IsRN03nVa8F0pw14O7vjVi2VFEJUgDvOYJjG7GgghHbtngCRBYAK
 ehsTyP8fD4tkvpwHTirgNAKqhwim6FUEMvKays1MEUoTF57m2LDpCE53ndAH88cVqLCi
 2Tiz4fl4+4Xp0RyoKUY3EX8kZxJTfbjt4B11CGSQu9p6ERt6XxZHJWa+TLJfWKJeb7GG
 sJZS6YY1dYSCJXCJ1TrVjznzzYkII/nEAB7DkW6uRd2QyJKiHDcPL9FqCoLohX54rC2f
 1WTu2LYORCNN/Atzd3+RHxC2+OvkIIBLpvrE7avduQj78KToSxuILRXnUn3UxHPi6yop
 VCRQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHBR//uY61iEanBXnIsiGKJaiUb8+DOziyP3HKsUReM13+4kXl2T2xdwdfMCllxdnMvW9EouqM=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEYvcmcy0o2p/MbcpQLIpTPL2wTPNfbZyMUavs9CDd9ccPhTi7V
 MSeZRsQhh5FbM+Tt+z3aUc/1hg9Ziw4htTdvtuMKjOlM0ZV10BFUO8mTRjKnoHBIOFR/pj/CkLR
 ncjR6jI+piw==
X-Gm-Gg: AZFdTZdpHEbIaHs9hMUefjftaoWmpOlIEKsHfDyYDMo0n3B5Vh7R7nxyLw4KKXGwx28
 i0hzkb4WHoXKJCMKYe1J5QC0+YXoWxPpWeM+lfI1lP7goFYt7kZlvyTri5AudV363WFZkMMytGn
 Kcb4JOmEzSrRtCW5Sn/wAR1jjWWYl9QRj9eCp/Dsm0Ky73JTWzcI8tQJ+w1K7F4+Z2939AwKe/s
 g5aDXw/jn+bBLBNdcjw03WgI1r7AYbwqfUtYpOE6WFO5VnXVrsxotiiWbi/9BLBqrQgDd0bd3YH
 s+fQp+RbaSkNsn4JI69HwrkPis2pEIELw9DDR6OQ4tgYocy6nGL3OwZ6JBZIvnKSOFHi8VzUblU
 NaNW9LDkR9gMcsxoukvyk5ROLjWgpgXkesmH3hPzhCUDNL6MWp4jYHvXx3eN4B5CMN2CK3Bioc7
 CfYce1erSjovh5UUCnBGilznQfiqFSbTA1LXRaISb3RKCnJWlJ7kpLY5tUkBNIJRKFyD4EZsPfI
 Q4FWtFbIJ0BntuSNcyezv+EgjbES+nuCPy0253N1PYP4e7bVimzqEOG8l6m7czZ2TZUIAX0yFr/
 yAqTYKo3xMcqDi5riGZ4XS2mj6wrKY14wkr2JN5u6DZVEtBFUlJb67uXAkHbZl3ytRGBYZT+pCb
 VRiV5AfKr5yZjryQ7PVuln9T8k6nK8t0Ywe7sb6/SBf3BIOXRjHWOsGmYRVMNa/RcdPjXnMCup/
 U9cI/EIhyBKS8r4eUvuhbwDGKKAJdu1woZ6zLddCS/Uan0/poAqADEHLTXz0LDSFD7YG8TOx+yx
 Q==
X-Received: by 2002:a05:6820:1391:b0:71a:e389:9270 with SMTP id
 006d021491bc7-73ac82668b5mr14189938eaf.79.1798472904055; 
 Mon, 28 Dec 2026 07:48:24 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-5210143ff85sm12806787fac.17.2026.12.28.07.48.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 07:48:23 -0800 (PST)
Date: Mon, 28 Dec 2026 09:48:21 -0600
From: Tom Rini <trini@konsulko.com>
To: Yixun Lan <dlan@kernel.org>
Cc: E Shattow <e@freeshell.de>, Junhui Liu <junhui.liu@pigmoral.tech>,
 u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, u-boot-spacemit@groups.io,
 Guillaume La Roque <glaroque@baylibre.com>, Bin Liu <b-liu@ti.com>,
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>,
 Eric Chung <eric.chung@riscstar.com>
Subject: Re: [PATCH v3 0/5] riscv: spacemit: k3: Add SPL LPDDR5 initialization
Message-ID: <20261228154821.GP7757@bill-the-cat>
References: <20261210-k3-ddr-v3-0-291af23695f7@pigmoral.tech>
 <20261211005931-GKE92780@kernel.org>
 <0eab8a29-7ca3-4e6b-a5c0-24787df7ed58@freeshell.de>
 <DNHOB5FDPBCF.1NVXBO49W0D26@pigmoral.tech>
 <4fb41791-fd51-4bd0-b97b-c05d59692e35@freeshell.de>
 <9a9e6aa6-34d5-4867-a9c9-81b108aacf41@freeshell.de>
 <20261211081941-GKG94693@kernel.org>
 <4bc674b4-a589-48b9-bed0-e64b266aad77@freeshell.de>
 <20261211102601-GKA230918@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="WwNrOdrs9Ko9pUsz"
Content-Disposition: inline
In-Reply-To: <20261211102601-GKA230918@kernel.org>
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--WwNrOdrs9Ko9pUsz
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 10:26:01AM +0000, Yixun Lan wrote:
> Hi E Shattow,
>=20
> On 01:08 Fri 11 Dec     , E Shattow wrote:
> > Hi Yixun,
> >=20
> > On 12/11/26 00:19, Yixun Lan wrote:
> > > hi E Shattow,
> > >=20
> > > On 22:25 Thu 10 Dec     , E Shattow wrote:
> > >> Postscript,
> > >>
> > >> On 12/10/26 22:19, E Shattow wrote:
> > >>> Hi Junhui,
> > >>>
> > >>> On 12/10/26 22:01, Junhui Liu wrote:
> > >>>> Hi E,
> > >>>>
> > >>>> On Fri Dec 11, 2026 at 9:46 AM CST, E Shattow wrote:
> > >>>>> Hi all,
> > >>>>>
> > >>>>> On 12/10/26 16:59, Yixun Lan wrote:
> > >>>>>> Hi Junhui,
> > >>>>>>
> > >>>>>> On 19:31 Thu 10 Dec     , Junhui Liu wrote:
> > >>>>>>> Add initial SPL support for LPDDR5 initialization on the Spacem=
iT K3
> > >>>>>>> SoC.
> > >>>>>>>
> > >>>>>>> The DDR driver follows the vendor initialization sequence, sele=
cts a
> > >>>>>>> memory profile using the DDR part number read from the board's =
EEPROM,
> > >>>>>>> and configures both DDR controllers and PHYs to perform LPDDR5 =
training.
> > >>>>>>>
> > >>>>>>> Loading the next boot stage is not implemented yet. SPL current=
ly
> > >>>>>>> returns BOOT_DEVICE_NONE and stops with "Unsupported Boot Devic=
e!"
> > >>>>>> I think above is obsolete, as we do implement SPL support now..
> > >>>>>>
> > >>>>>>> after successful DRAM initialization. No LPDDR4X boards are cur=
rently
> > >>>>>>> available for testing, so LPDDR4X support will be added in a se=
parate
> > >>>>>>> series in the future.
> > >>>>>>>
> > >>>>>>> Tested on 8 GiB and 16 GiB Pico-ITX boards and an 8 GiB COM260 =
board by
> > >>>>>>> entering BootROM USB download mode and running:
> > >>>>>>>
> > >>>>>>>   fastboot stage spl/u-boot-spl-mkimage.bin && fastboot continue
> > >>>>>>>
> > >>>>>>> This series depends on:
> > >>>>>>> [PATCH v3 05/13] pinctrl: spacemit: Add SPL support for K1/K3 p=
inctrl driver
> > >>>>>>> https://lore.kernel.org/u-boot/20261127103030.4647-6-linux.amoo=
n@gmail.com/
> > >>>>>>>
> > >>>>>>> ---
> > >>>>>>> Changes in v3:
> > >>>>>>> - Allow DDR profile fallback when reading the part number from =
EEPROM
> > >>>>>>>   fails.
> > >>>>>>> - Collect tags.
> > >>>>>>> - Link to v2: https://patch.msgid.link/20261203-k3-ddr-v2-0-44e=
e34164537@pigmoral.tech
> > >>>>>>>
> > >>>>>>> Changes in v2:
> > >>>>>>> - Fall back to MT62F1G32D2DS for missing or unsupported part nu=
mbers
> > >>>>>>>   in the DDR driver.
> > >>>>>>> - Replace manual I2C pinmux setup with the SPL pinctrl driver.
> > >>>>>>> - Rename the DDR controller node to memory-controller@cb000000.
> > >>>>>>> - Revise commit messages.
> > >>>>>>> - Link to v1: https://patch.msgid.link/20261106-k3-ddr-v1-0-1e6=
0e1d78020@pigmoral.tech
> > >>>>>>>
> > >>>>>>> ---
> > >>>>>>> Junhui Liu (5):
> > >>>>>>>       ram: spacemit: Add DDR driver for K3 SoC
> > >>>>>>>       riscv: spacemit: k3: Add SPL initialization support
> > >>>>>>>       riscv: dts: spacemit: k3: Add SPL device and image descri=
ptions
> > >>>>>>>       configs: spacemit: k3: Enable SPL support
> > >>>>>>>       doc: spacemit: k3: Add SPL build instructions
> > >>>>>>>
> > >>>>>> As all subsequent patches depend on this series, I would take it
> > >>>>>>
> > >>>>>> Reviewed-by: Yixun Lan <dlan@kernel.org>
> > >>>>>>
> > >>>>>
> > >>>>> The suggestion in U-Boot IRC discussions is to describe in docume=
ntation
> > >>>>> how to build from source any blob dependency when source is avail=
able,
> > >>>>> in particular the I-mem training blob that is described by this s=
eries.
> > >>>>>
> > >>>>> Is there a reason this I-mem training blob source code is not imp=
orted
> > >>>>> into U-Boot directly?
> > >>>>
> > >>>> The vendor tree also embeds the I-mem blob as a precompiled binary
> > >>>> array, without the blob source code or build rules to regenerate i=
t.
> > >>>> Keeping such a large array of opaque binary data in the source tree
> > >>>> would make the code harder to read, so we extracted it into an ext=
ernal
> > >>>> file.
> > >>>
> > >>> That is a problem for U-Boot mainline if there is no instruction ho=
w to
> > >>> obtain the source or to compile it. Without regard to code readabil=
ity
> > >>> for a large array of numerical values ***a pre-compiled blob from a
> > >>> vendor fork of U-Boot is to be avoided for the mainline U-Boot
> > >>> compilation process.***
> > >>>
> > >>> The preferable outcome would be to separate out this data to a head=
er
> > >>> file (or files) and convince upstream to work with upstream firstly=
 and
> > >>> sync with upstream for their fork.
> > >>
> > >> Correction, this should read "The preferable outcome would be to
> > >> separate out this data to a header file (or files) and convince
> > >> //VENDOR// to work with upstream firstly and sync with upstream for
> > >> their fork."
> > >>
> > > If I understand here correctly, are you suggesting vendor to do the
> > > same as the way we(upsteam) doing here - using binman to package imem=
=2Ebin?
> > > I would agree with above and generally think it's a good idea to sync
> > > the work..
> > >=20
> > > Btw, to clarify, imem.bin is a binary blob running inside DDR PHY's
> > > MCU to train DDR timing, which is neither a RISC-V executable image, =
so
> > > I think maintaining as firmware out of U-Boot is a proper way to go.
> > >=20
> > > To make it clear, I'd strongly object to include it as a header file.
> >=20
> > Assume that this will be reverse engineered into meaningful ARCv2
> > assembly code (as that is true, it already has been done by some "A.I."
> > experiment). Where would you place this non-RISC-V code in the tree?
> >=20
> Not saying decoding into assembly code in reverse engineering way is
> out of scope of my interests. Even someone willing to pursue this way,
> I'd still believe it's the right way to keep it maintained out
> of U-Boot tree, as an independent repository - same way as opensbi.

Agreed.

> For U-Boot, it should be compatible with either way, so no matter how
> the final ddr imem binary is generated, U-Boot always deal with a blob,
> 1) a prebuilt binary 2) or a binary built from source or assembly code..

Yes, and via binman, like all of the other cases where there's some
binary blobs that we must deal with, for various needs. This for example
sounds very similar to the cases of many aarch64 platforms with a binary
blob for DDR training.

--=20
Tom

--WwNrOdrs9Ko9pUsz
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCazKEwQAKCRAr4qD1Cr/k
Ctn6AQCK9zZ9vynjOkYHJH4mh3rpB572ytynfsj9/ZKVBfNiUQEAt+POLPMUryQ+
7fxIY0vNCYgbqxW/f3LWZBJtrVVFxQo=
=Bnpn
-----END PGP SIGNATURE-----

--WwNrOdrs9Ko9pUsz--
