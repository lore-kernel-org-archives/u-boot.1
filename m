Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7715606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 13:27:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vkCxiinY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HjB1kYo8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 14F8C40F4A;
	Fri, 18 Dec 2026 13:27:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LScxb4ingaMy; Fri, 18 Dec 2026 13:27:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1121040EC7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797600440;
	b=J1jP3edjTCNBQr9AKf1SfP+x4NADmCfJKbHKDUdYA61tOA4AqDr2YFSHB30jZSau5m9u
	 MOqmK2vDu5WNWrFS7Jk6NvU/DDeupFlZp/kOpYdjfVcRNn283z/QBSdNzqH/CQxZD1T1Q
	 mtuxQPZz6eQj3u6G0BGjDL4ThJ62sRhdIuDF9Y+Zfazyq7mhHu98DHoHK9U0SLnnUPLcD
	 ZFQuzeEm2FVhEannGUk2+PIDSzKYbolBFnTel1UDkHz3ATHWEIqqgsioxHi8u3tt85CdQ
	 U8g2A2sUR1icQkrMVRK/kHmlEXdghtcxlstHMy8d9J/QO1OKdkj8RG+Mtz1L7z/d1Gw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797600440;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-Virus-Scanned:
	 X-Virus-Status:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=7AKPUwv2ELokSEVFXHw+M3qsT53255YfCI7oTOtj/ow=;
	b=ql5VPwaF/NN/pSkODwPbVEdbEJgCGYXHjlwdtvmP+N0Y/xqWrBsK7RibEG3D9r5oe6S/
	 TinMpTXdJbN3fCC81Ko7rFwCYqWxVTHOLuDVP1rfdEbyvnmYETxkuUjN/+HcV8BfW2Xdi
	 fzc3kdTLPVAr75doWEJ0hessQ2mymxt7+m4OUFKCfWUpSXbjXHn/bOlHQAtWjJECy7FfP
	 L3KiIpmXPFR/kO9AHvUneuWGXD8BunTykFcP+7dV9asWDBHy9pjOpjqTk9cO7SHJm7lad
	 pV5FdWTMqzHCw1BWtEY+vskMpDqB+SYcPOVx42sQlq5BJpeZ8+3oFlzjzeHn6MikE0g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797600440;
	bh=7AKPUwv2ELokSEVFXHw+M3qsT53255YfCI7oTOtj/ow=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=vkCxiinY7DilZt623eyZk3iZdYqzqQudyr69mGhTM5Cqb2Vg6Gb4uRmiHQA4tGUkS
	 fpnhl7AbEE075xur3lXNarogFtYILTz/ZV0ZGKf5p+NPg1Z2qMiYNS3tgejiVLUXH1
	 Xx8eav70oMGFGLHANBbpzqXuQVj+m0qtq7RcPf/nZpPr9MXn7kAKooLJy4GvnpzCVO
	 OCq6uAhmjfTp8tT/xO3x+W9R2FnW4cgSKQ32A2ATKCtOrRnkJI4NmLHWOM8qKhQAyT
	 r9Y5ujxarxAR6TDjKEgnTQo5wsF0FPbAIvVI7HBFWBFeGJ8Y02y+iAe3YS/nHPbYJG
	 h2YS5Zs1Ky3kw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1121040EC7;
	Fri, 18 Dec 2026 13:27:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 080ACF3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 05:09:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E1FBD822E9
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 05:09:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GWg7n1jQd_5N for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 05:09:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 51393822E3
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=diehard.dave@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; spf=fail smtp.mailfrom=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=HjB1kYo8
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 51393822E3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 05:09:42 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 0DE7884119; Fri, 18 Dec 2026 06:09:40 +0100 (CET)
Received: from mail-ed1-x52a.google.com (mail-ed1-x52a.google.com
 [IPv6:2a00:1450:4864:20::52a])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 8E0738056B
 for <u-boot@lists.denx.de>; Fri, 18 Dec 2026 06:09:31 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=diehard.dave@gmail.com
Received: by mail-ed1-x52a.google.com with SMTP id
 4fb4d7f45d1cf-6b587538a37so1716421a12.2
 for <u-boot@lists.denx.de>; Thu, 17 Dec 2026 21:09:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797570571; x=1798175371; darn=lists.denx.de;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7AKPUwv2ELokSEVFXHw+M3qsT53255YfCI7oTOtj/ow=;
 b=HjB1kYo83G/JeL2g7BcsBcQpk/shd/3v397TfVEFEwqENHHNnEO6gk6FZAcVE5543g
 /L6vRo0+pPAoAYNBAjwA2X/y6mlaLRb1eYRVNOaH29vUT62/P8K5/njzdkLba4BD+vE0
 Fji9WCFy316HvyXM/S0pX0a1VkkGknsV7MkCX6L8WZtbMSaQkNvfuWNEM+VgXtQmntL6
 UW4lDmCt7vBkjA9mRolRdgmgeXwVA9gzQodRejsr/+FcgSz4zxvc28AL02Io+pLHg1lT
 v3ofqdYIvGqtg2hvwykapPIpMkCCIVfls+aj+HbjY2fK4O7hvmdyGbBZr1DrlmurQ8wy
 pMYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797570571; x=1798175371;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=7AKPUwv2ELokSEVFXHw+M3qsT53255YfCI7oTOtj/ow=;
 b=Za1pKfgrEkvTWVj5wDMbkl/wrz9UlQUmr/xcpfl9TBVAy6wCDFkwdUoS3IHv9LUjh2
 GQlk5td45jhhacm0S9uMqfZk7XAqxG9j8cVu9sWtlOvrTAMf/FYcfB2IAeVMLMrjoBNL
 TulrCUu7jMprCVkABsLxL/3UOyuqoN2Mst+QNN81WthiJ1AqyBsLxToH2PkPAe5mVlQX
 mzvM8Itfm4XgUIBf/CHHwOrfOlTq3PVm2KO91gScTV5JMzo8j/eBi/AWMV79kyM/xx15
 GLGvD+uVb+qQqkWNkbxpWU38W2O9f6R7W9AtOhzV3hisThvTV9vMe4seziE6Ylb2TAjd
 sqGg==
X-Gm-Message-State: AB4q+uH7r0zA2t0Cuzop+F9IsoHsKmUyyZrARcZ3HpYrs38Q5vMPwIRd
 RNTKn3ZeL3tufGGLQbmDWpVLYbLLjOlp3BOTZoT0zwxf9NVq5JLJIdnVpceLJHIxzU2sSZWo1fg
 HvqEQOkwG4XrbEREeDVBcMv97LhNFJ8c=
X-Gm-Gg: AZFdTZc1kX0HzowdTr83GPETOdxTVgRVzSCe9M/o5YukcOiVYZz4fNcz9BHJjJXil9T
 D/aEOxJZOL2bW1G+JrP4y0pMlenou3jIEggoYiU/HyBsZ2cAgQ74IpB+9VzvI+yTj1GTRC8c0vr
 P8iC1OGv8a3G0967KBVKAqqUkshsj3T/6p+9IXWgxNRQ84e355oNd0y2rHwzidAvyppID3ta0zN
 lDr0J6po7utCZJRMToSPznGVAN+vxof7+usr0aswqRB0IuWq/JMtwEpwF7OUARPLFAr/+iYGzor
 vTzh4ZlU0csg1D6wfuNSXrU5YdExBcoL2Z2DH+MHq8EfVIC9hiwNXxaLwir0XbmHZUdkYNt9Hgu
 +rRoXZ0KOxzK59tqz3EAlpZyOGnruP1aDI3IvRq+1HSbNY02YKkLATOMfwp9y7ER0thcAaG3Qg6
 JTemSm
X-Received: by 2002:a05:6402:11ce:b0:6c3:ad9d:f3d4 with SMTP id
 4fb4d7f45d1cf-6cb36247d0cmr2420961a12.44.1797570570737; Thu, 17 Dec 2026
 21:09:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Dave Shaw <diehard.dave@gmail.com>
Date: Thu, 17 Dec 2026 22:09:19 -0700
X-Gm-Features: Aa3M54pch7yuWVOGYL2vDdHACm44-atZrBmY5FAJmop_22iPIj4KxzTpbHCqL4M
Message-ID: <CAHgoDOtP6Bwr3cGV26Egfe1TGx8yp4G2pF1z7cqcn0=B33oY3Q@mail.gmail.com>
Subject: A133 DDR4: hardcoded MR0/MR6/DRAMTMG6 in a133_ddr4.c don't match
 boot0 on another board
To: linux-sunxi@lists.linux.dev
Cc: u-boot@lists.denx.de, Andre Przywara <andre.przywara@arm.com>, 
 MasterR3C0RD <masterr3c0rd@epochal.quest>
Content-Type: multipart/alternative; boundary="00000000000053db2f0662e1833d"
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-Mailman-Approved-At: Fri, 18 Dec 2026 13:27:18 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-0.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_FAIL,SPF_HELO_NONE autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000053db2f0662e1833d
Content-Type: text/plain; charset="UTF-8"

Hi all,

I'm bringing up mainline U-Boot on the FLSUN Speeder Pad, the touch screen
of the FLSUN V400 3D printer. It's an A133 with an AXP806 and two 4 Gbit
x16 DDR4 chips (1 GiB). With current master and the DRAM values copied from
the pad's boot0 header, the SPL detects the geometry and size correctly but
the memory isn't usable: a write/read-back test in SPL fails and the SPL
stack in DRAM gets corrupted.

boot0 on this board reports (and its own test passes):

  DRAM BOOT DRIVE INFO: V0.59
  DRAM_VCC set to 1200 mv
  DRAM CLK =792 MHZ
  DRAM Type =4 (3:DDR3,4:DDR4,7:LPDDR3,8:LPDDR4)
  DRAM SIZE =1024 MBytes, para1 = 60fa, para2 = 4000000, dram_tpr13 = 6001
  dram_tpr11 = f101511,dram_tpr12 = f0f1512

  dram_para: clk 0x318, type 4, dx_odt 0x03030303, dx_dri 0x0c0c0c0c,
  ca_dri 0x1919, para0 0x12131615, para1 0x60fa, para2 0x04000000,
  mr0 0x520, mr1 0x601, mr2 0x8, mr3 0, mr4 0, mr5 0x400, mr6 0x862,
  mr11-mr22 0, tpr0 0, tpr1 0x80000000, tpr2 0, tpr3 0,
  tpr6 0x3380a080, tpr10 0x2f7777, tpr11 0x0f101511, tpr12 0x0f0f1512,
  tpr13 0x6001, tpr14 0x19191c1c

The SPL with those values (CONFIG_SUNXI_DRAM_A133_DDR4, DRAM_CLK=792) and
the
driver's DEBUG output:

  DRAM:Testing ranks = 1, 32-bit bus: read calibration failed
  Testing ranks = 1, 16-bit bus: read calibration failed
  Testing ranks = 0, 32-bit bus: OK
  cols = 2^10, rows = 2^15, banks = 4, bank groups = 2, ranks = 1, width =
32
   1024 MiB

I then read the DRAM controller registers on the running stock system (boot0
left them set, read-only through /dev/mem) and compared them with what
a133_ddr4.c computes for 792 MHz. Everything matches except three values:

  reg              stock boot0   mainline a133_ddr4.c
  INIT3 (MR0/MR1)  0x05200601    0x08400601
  INIT7 (MR6)      0x00000862    0x00000826
  DRAMTMG6         0x02020005    0x20200005

and mctl_mr_write() in dram_sun50i_a133.c also programs MR0 = 0x840
directly.
MR0 0x520 is CL 13 / WR 14, while 0x840 is CL 18 / WR 18. DFITMG0, DRAMTMG2
(RL/WL) and the rest are the same on both, so on this board the controller
is
set up for boot0's latency while the chips are told CL 18, which would fit
the
read failures.

Questions:

1. Are the 0x840 / 0x826 / DRAMTMG6 values specific to the board the DDR4
   timings were taken from? If so, would you take a patch that takes MR0 and
   MR6 from Kconfig (CONFIG_DRAM_SUNXI_MR0 / _MR6, like MR11-MR22 already
are),
   defaulting to today's values?
2. Is the DRAMTMG6 difference (0x20 vs 0x02 in the upper fields) known?

I've built an SPL with the three stock values and will report whether it
fixes this board. The DTS and defconfig for the pad are small; I can send
them once DRAM works. Separately, AXP305_POWER currently depends on
MACH_SUN50I_H616, and the pad needs the same driver for its AXP806, so that
dependency would need extending to A133 too. Its CONFIG_AXP_DCDC4_VOLT
default
of 1500 is also a trap for DDR4 boards: it sets the DRAM rail to 1.5 V.

Thanks,

Dave Shaw
diehard.dave@gmail.com

--00000000000053db2f0662e1833d
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi all,<br><br>I&#39;m bringing up mainline U-Boot on=
 the FLSUN Speeder Pad, the touch screen<br>of the FLSUN V400 3D printer. I=
t&#39;s an A133 with an AXP806 and two 4 Gbit<br>x16 DDR4 chips (1 GiB). Wi=
th current master and the DRAM values copied from<br>the pad&#39;s boot0 he=
ader, the SPL detects the geometry and size correctly but<br>the memory isn=
&#39;t usable: a write/read-back test in SPL fails and the SPL<br>stack in =
DRAM gets corrupted.<br><br>boot0 on this board reports (and its own test p=
asses):<br><br>=C2=A0 DRAM BOOT DRIVE INFO: V0.59<br>=C2=A0 DRAM_VCC set to=
 1200 mv<br>=C2=A0 DRAM CLK =3D792 MHZ<br>=C2=A0 DRAM Type =3D4 (3:DDR3,4:D=
DR4,7:LPDDR3,8:LPDDR4)<br>=C2=A0 DRAM SIZE =3D1024 MBytes, para1 =3D 60fa, =
para2 =3D 4000000, dram_tpr13 =3D 6001<br>=C2=A0 dram_tpr11 =3D f101511,dra=
m_tpr12 =3D f0f1512<br><br>=C2=A0 dram_para: clk 0x318, type 4, dx_odt 0x03=
030303, dx_dri 0x0c0c0c0c,<br>=C2=A0 ca_dri 0x1919, para0 0x12131615, para1=
 0x60fa, para2 0x04000000,<br>=C2=A0 mr0 0x520, mr1 0x601, mr2 0x8, mr3 0, =
mr4 0, mr5 0x400, mr6 0x862,<br>=C2=A0 mr11-mr22 0, tpr0 0, tpr1 0x80000000=
, tpr2 0, tpr3 0,<br>=C2=A0 tpr6 0x3380a080, tpr10 0x2f7777, tpr11 0x0f1015=
11, tpr12 0x0f0f1512,<br>=C2=A0 tpr13 0x6001, tpr14 0x19191c1c<br><br>The S=
PL with those values (CONFIG_SUNXI_DRAM_A133_DDR4, DRAM_CLK=3D792) and the<=
br>driver&#39;s DEBUG output:<br><br>=C2=A0 DRAM:Testing ranks =3D 1, 32-bi=
t bus: read calibration failed<br>=C2=A0 Testing ranks =3D 1, 16-bit bus: r=
ead calibration failed<br>=C2=A0 Testing ranks =3D 0, 32-bit bus: OK<br>=C2=
=A0 cols =3D 2^10, rows =3D 2^15, banks =3D 4, bank groups =3D 2, ranks =3D=
 1, width =3D 32<br>=C2=A0 =C2=A01024 MiB<br><br>I then read the DRAM contr=
oller registers on the running stock system (boot0<br>left them set, read-o=
nly through /dev/mem) and compared them with what<br>a133_ddr4.c computes f=
or 792 MHz. Everything matches except three values:<br><br>=C2=A0 reg =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0stock boot0 =C2=A0 mainline a1=
33_ddr4.c<br>=C2=A0 INIT3 (MR0/MR1) =C2=A00x05200601 =C2=A0 =C2=A00x0840060=
1<br>=C2=A0 INIT7 (MR6) =C2=A0 =C2=A0 =C2=A00x00000862 =C2=A0 =C2=A00x00000=
826<br>=C2=A0 DRAMTMG6 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0x02020005 =C2=A0 =C2=A0=
0x20200005<br><br>and mctl_mr_write() in dram_sun50i_a133.c also programs M=
R0 =3D 0x840 directly.<br>MR0 0x520 is CL 13 / WR 14, while 0x840 is CL 18 =
/ WR 18. DFITMG0, DRAMTMG2<br>(RL/WL) and the rest are the same on both, so=
 on this board the controller is<br>set up for boot0&#39;s latency while th=
e chips are told CL 18, which would fit the<br>read failures.<br><br>Questi=
ons:<br><br>1. Are the 0x840 / 0x826 / DRAMTMG6 values specific to the boar=
d the DDR4<br>=C2=A0 =C2=A0timings were taken from? If so, would you take a=
 patch that takes MR0 and<br>=C2=A0 =C2=A0MR6 from Kconfig (CONFIG_DRAM_SUN=
XI_MR0 / _MR6, like MR11-MR22 already are),<br>=C2=A0 =C2=A0defaulting to t=
oday&#39;s values?<br>2. Is the DRAMTMG6 difference (0x20 vs 0x02 in the up=
per fields) known?<br><br>I&#39;ve built an SPL with the three stock values=
 and will report whether it<br>fixes this board. The DTS and defconfig for =
the pad are small; I can send<br>them once DRAM works. Separately, AXP305_P=
OWER currently depends on<br>MACH_SUN50I_H616, and the pad needs the same d=
river for its AXP806, so that<br>dependency would need extending to A133 to=
o. Its CONFIG_AXP_DCDC4_VOLT default<br>of 1500 is also a trap for DDR4 boa=
rds: it sets the DRAM rail to 1.5 V.</div><div><br></div><div><span style=
=3D"background-color:transparent">Thanks,</span></div><div><div dir=3D"ltr"=
 class=3D"gmail_signature" data-smartmail=3D"gmail_signature"><div dir=3D"l=
tr"><div><br></div><div>Dave Shaw</div><div><a href=3D"mailto:diehard.dave@=
gmail.com" target=3D"_blank">diehard.dave@gmail.com</a></div></div></div></=
div></div>

--00000000000053db2f0662e1833d--
