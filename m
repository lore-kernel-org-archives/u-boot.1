Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E124606A32D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 09:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TLng6QjU;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=NCGKHf6w
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0BBAC810B0;
	Wed,  9 Dec 2026 09:11:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Bg4NJDHWwhvB; Wed,  9 Dec 2026 09:11:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EB58080E20
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796807513;
	b=DPefQJMYYnpxq2jcb9jEaL2CCgFdCL1zmHalotj3NnJKFWHGC5SwtamDRrQs3+JxdQYT
	 ylhueK1LlBPKCBTRxCGwqbYmwpBJK5g4W3BiH5NO97jvE4p7FfNJfWXEH1YeCOMnEG3Co
	 WBFNAS0nuFbrVfKWrOagECF+UNxYgfqaBH+XViG+9gTLM90ARpp4dv2GdQh+sTQYitmGC
	 LvYDzA6WNnj3U8w4HUEp8ZSsExRi4wx4aISM6MltOjvW19rV4rIHW/dv/cduO+8U8yEZI
	 nECgRKRGecH9Fjly8z9dLtawKGCvfXwUSsmSBG8HqgVUaAealF0ENAgKJwWGa2RMgrg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796807513;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=mPmY3mJ26itCs8KBMwZMjY4BQqR4B+5kUJ+H0XWcyAE=;
	b=kGFiUb8YeOEzbrT/tszAI5YxghjOOfEEYV1XqG3xzh6x24zUKKiSXlrhDQKMbm0dqf71
	 hnZjeaFv4uGc/1hAPiNdU2tXNEG7UM9vBNJo13m4xsyjbYFTn6P4uGGdNF+CN1ukYbpVv
	 yRCo79/SoUgKfPJc6UMLhOdbyFes5twPSwfFBpmjiC0XV9++aEPBSp8+dZPCrnDIUsCyQ
	 AezEHLK7a+StTEgjF49s/XW1/wLr6oP2V3dDHrSTegvRay+CezFeKKBH7T7z7qLu54TE0
	 NQe1wZwsmT6/l3QADh8hnqDeF8q1uDyFPW9GOCCxGXRvKF0fbfoeV1M0yi3mVXfSQbQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=NCGKHf6w;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796807513;
	bh=mPmY3mJ26itCs8KBMwZMjY4BQqR4B+5kUJ+H0XWcyAE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TLng6QjU1fSemoRFZTOCwrHo3Tudh3KXk9al1WgfilCIyNFqmXqo0woGWMbm87J3g
	 BLSCG3amH1H8QGABs2XHR1aG+6ibu+5gYwerFyj4MXGMbvmYVMifNqF/gKRcsv+tIk
	 0BX/jqXvft3z4tOxbL/kNvCxmjuSwAa9rxQwW91V5oMkkEtzcvktCCAV5o3V5TohWk
	 grgN7X1OyUKVOPgJmn36i/JzGotFoV4JwS1C8wJN2sLSevMSoM2YOCh9J5CzSsI5Dt
	 ldYM4MDR7Q9DAErXy5YoyoT+pU953Jw0hLP7k+bfltVGpW7S4OXYna04AHQVXebeyP
	 jcJNG/fb90t4Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EB58080E20;
	Wed,  9 Dec 2026 09:11:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C40442FF
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:11:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A9A0380E20
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:11:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E6_yVC8aNSUf for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 09:11:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6BD3180C42
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=NCGKHf6w
Received: from mail-ej1-x62d.google.com (mail-ej1-x62d.google.com
 [IPv6:2a00:1450:4864:20::62d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6BD3180C42
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:11:49 +0000 (UTC)
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c505b2e1cb9so92792666b.2
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 01:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796807508; x=1797412308;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=mPmY3mJ26itCs8KBMwZMjY4BQqR4B+5kUJ+H0XWcyAE=;
 b=NCGKHf6weQUmK1DlesKR4PizKZimi/nEUuG1wfrpSNCMpQJknwN3CGS3X1hpklTXdv
 b/zqooxelRVo2D19Mpma5w93+WligmuqjmRuAH9sJjV5K+ni2c1xev6LFGG/bUTNT2Jc
 3/Jnh4bpnvcFHfN9od0QTPVgaVSqnrMmnyOg66lqoh2Ht3+L23dV0WaTDCwNc9GN0+6m
 SozTjPNnlFeV3jLqLx7ASdwS1GEcuxx6bkNICuwMsCNDHOzMMdAado0xbakLlqpVr67E
 U/un7s7hYUqtnF2p59h2msSOy9NIuDHKaPODtg/3DxWpumK+F1t0HsRaUWf0pfM1J5pb
 Dp/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796807508; x=1797412308;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mPmY3mJ26itCs8KBMwZMjY4BQqR4B+5kUJ+H0XWcyAE=;
 b=OMbv8GHf63/ikaXfeSytXfBo6IULJ761cGD2gVq5eF6RKVBir93bdnteAr9BH0Zhl/
 Nv2p3YuW88EkQnQeZLn/OgJqENj1UqLZ4M03NvTwx+BZuteMgCtutXU/PZhsSj8qeAPc
 eFd0sE0Q8WP66OpQeZeiQe2jBu/0/TliBXPE1IRP97pWE9674FqL64JzLp4fOiuJIgZm
 b+CGgHtgFxx2AA93mZHoS6P2LIqouC/Ln7JxxxKul4JU4Sh94xEFBAniSgDLUB+BEkPw
 jpydwfqL9wK0qR+cZ9aPgnbiwYl7gGl/Hi9u/nHhIx7C6xl1vV92bo7imtTWJtWiED39
 Ub0g==
X-Gm-Message-State: AB4q+uGaowmemn257eLm9QYy33FeZwEUH1PsO5/8DmmFPdKiJjnXKCu3
 JNHwV7eVz8EZmWHVRi+RdvvPPmUy4tB7Mj62rl68YqhFWejdYtqA/yOQ9Zzci67m6EehdNHm9fO
 r5kf5dz31W8/CyJb7yME2h6BdYKrYF7a6OKQuH0QRIdBsO4BX2kAeQMYoPA==
X-Gm-Gg: AZFdTZdeC4OpWVHV2KfNJeUvyiEGbUMmvOE2VdY3AxXb7GU8DJIM2Zo8xg6xd/4lFnZ
 E3xRKExOhEAs14zM4N0jz89h5Q9TUBN3CF531I585p+/Du2IPg/Cagukjr2aAtDE4cqcQBbNR8J
 pYUrS3Ol/IcmjEvRcNV75fGOWaGGpypCMge+IPSWJQ65wb7jLvbcVZf8kllHgwj5OtMtS1Fyrwd
 2bHJoTU2ZQgXxlQ5dWyNaiGEWErydeqJUud5Ze17aTO81108DShoV5bFq5EiXJ6fxTnUA90mk7d
 8qau1gJFas0ujlxs5FuvL6whlaqhoCPYtfHQbmapJ0/EU4aoy+9NmYyIgzETRplVbu/wgAgVrd2
 UIybcPNX0Ma/sV/UMpyQwyP4NCMH3+m1Qlo3z8qCjOklJkyiyB4/NtYt9DWp1qtS5tWd8HLLbTe
 LN7mM0ou+2iA9G9h9n8X3lC9IIPLBl9lQdw7WfcexQ5KidG+xRNLERi13b
X-Received: by 2002:a17:906:81c5:b0:c4c:ddd1:cffa with SMTP id
 a640c23a62f3a-c559647f5eamr115779666b.29.1796807507860; Wed, 09 Dec 2026
 01:11:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-k3-pico-itx-add-ufs-support-v1-0-d806b6d2db00@baylibre.com>
 <20261207-k3-pico-itx-add-ufs-support-v1-5-d806b6d2db00@baylibre.com>
 <0bf02a94-41c4-4b7e-b029-2ec3ac07cd2d@freeshell.de>
In-Reply-To: <0bf02a94-41c4-4b7e-b029-2ec3ac07cd2d@freeshell.de>
From: Julien Stephan <jstephan@baylibre.com>
Date: Wed, 9 Dec 2026 10:12:06 +0100
X-Gm-Features: Aa3M54rqBl-FKLC7Z9cQbh7AoOMWsENyOghSgVXs6u2IXUS1S1TPLKikRA4UBs8
Message-ID: <CAEHHSvZbGkDvrZGCV8dxrDE8QNvWHXfKZXJTgSxiJKgZrvC=VQ@mail.gmail.com>
Subject: Re: [PATCH 5/6] riscv: dts: spacemit: k3: add UFS host controller to
 Pico-ITX
To: E Shattow <e@freeshell.de>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Lukasz Majewski <lukma@nabladev.com>, Yixun Lan <dlan@kernel.org>,
 Tom Rini <trini@konsulko.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 Bhupesh Sharma <bhupesh.linux@gmail.com>, 
 Neha Malcom Francis <n-francis@ti.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Le lun. 7 d=C3=A9c. 2026 =C3=A0 18:05, E Shattow <e@freeshell.de> a =C3=A9c=
rit :
>
> Hi Julien,
>
> On 12/7/26 08:18, Julien Stephan wrote:
> > The UFS host controller node is not in the upstream k3.dtsi yet. Copy
> > it verbatim from the pending Linux DT patch [1] into a U-Boot specific
> > dtsi, and enable it on the Pico-ITX board.
> >
> > The dtsi is included from the board -u-boot.dtsi as those are pulled
> > in before CONFIG_DEVICE_TREE_INCLUDES. Drop it once the node lands in
> > dts/upstream.
> >
> > [1]: https://patch.msgid.link/20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290=
c6c@kernel.org
> >
> > Signed-off-by: Julien Stephan <jstephan@baylibre.com>
> > ---
> >  arch/riscv/dts/k3-pico-itx-u-boot.dtsi |  6 ++++++
> >  arch/riscv/dts/spacemit-k3-ufshc.dtsi  | 34 ++++++++++++++++++++++++++=
++++++++
> >  board/spacemit/k3/MAINTAINERS          |  1 +
> >  3 files changed, 41 insertions(+)
> >
> > diff --git a/arch/riscv/dts/k3-pico-itx-u-boot.dtsi b/arch/riscv/dts/k3=
-pico-itx-u-boot.dtsi
> > index 8995d5e137e..615ab4fc326 100644
> > --- a/arch/riscv/dts/k3-pico-itx-u-boot.dtsi
> > +++ b/arch/riscv/dts/k3-pico-itx-u-boot.dtsi
> > @@ -3,7 +3,13 @@
> >   * Copyright (c) 2026 E Shattow <e@freeshell.de>
> >   */
> >
>
> > +#include "spacemit-k3-ufshc.dtsi"
>
> Delete, follow instead the example:

Hi E,

Sure, done in v2.

>
> > +
> >  /* https://lore.kernel.org/linux-riscv/20261115195112.32120-3-e@freesh=
ell.de/
> >   * riscv: dts: spacemit: k3: use pico-itx 8gb memory configuration
> >   */
> >  / { memory@100000000 { reg =3D <0x1 0x00000000 0x2 0x00000000>; }; };
>
> There should be a comment with the upstream series or patch description
> and link to that LKML discussion. In this situation it would be as:
>
> /*
> https://lore.kernel.org/all/20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@=
kernel.org/
> *  riscv: dts: spacemit: k3: Add UFS support
> */
> &soc {
>         ufshc: ufshc@c0e00000 {
>                 compatible =3D "spacemit,k3-ufshc";
>                 reg =3D <0x0 0xc0e00000 0x0 0x40000>;
>                 clocks =3D <&syscon_apmu CLK_APMU_UFS_ACLK>,
>                          <&syscon_apmu CLK_APMU_UFS_REFCLK>;
>                 clock-names =3D "axi", "ref_clk";
>                 resets =3D <&syscon_apmu RESET_APMU_UFS_ACLK>;
>                 interrupts =3D <135 IRQ_TYPE_LEVEL_HIGH>;
>                 lanes-per-direction =3D <2>;
>                 operating-points-v2 =3D <&ufs_opp_table>;
>                 status =3D "disabled";
>
>                 ufs_opp_table: opp-table {
>                         compatible =3D "operating-points-v2";
>
>                         opp-1 {
>                                 opp-hz =3D /bits/ 64 <491520000>,
>                                          /bits/ 64 <19200000>;
>                         };
>                 };
>         };
> };
>
> > +
> > +&ufshc {
> > +     status =3D "okay";
> > +};
>
> Delete, this instead goes in each of board-specific -u-boot.dtsi files
> k3-com260-u-boot.dtsi and k3-pico-itx-u-boot.dtsi each again with an
> upstream series description and link to the LKML discussion. The order
> of precedence is intentionally such that spacemit-k3-u-boot.dtsi is
> explicitly included before the automatic inclusion of upstream
> dts-specific board files, so that this order of operations functions
> correctly.

I tried putting the node in spacemit-k3-u-boot.dtsi with only the
status override in the board files, but it does not build: cmd_dtc in
scripts/Makefile.lib appends the automatic board -u-boot.dtsi first
and
CONFIG_DEVICE_TREE_INCLUDES after it, so dtc hits &ufshc before the
label is defined.

So for v2 both k3-pico-itx-u-boot.dtsi and k3-com260-ifx-u-boot.dtsi
carry the full node from followed by the status override, each with
the same comment. I only have a Pico-ITX, so CoM260 is build tested
only.

Cheers
Julien
>
> > diff --git a/arch/riscv/dts/spacemit-k3-ufshc.dtsi b/arch/riscv/dts/spa=
cemit-k3-ufshc.dtsi
> > new file mode 100644
> > index 00000000000..3576876b372
> > --- /dev/null
> > +++ b/arch/riscv/dts/spacemit-k3-ufshc.dtsi
> > @@ -0,0 +1,34 @@
> > +// SPDX-License-Identifier: GPL-2.0-only OR MIT
> > +/*
> > + * SpacemiT K3 UFS host controller.
> > + *
> > + * Copyright (c) 2026 SpacemiT (Hangzhou) Technology Co. Ltd
> > + *
> > + * Not part of the upstream k3.dtsi yet. Copied verbatim from the Linu=
x patch
> > + * "riscv: dts: spacemit: k3: Add UFS support" (v6), drop this file on=
ce the
> > + * node lands in dts/upstream.
> > + */
> > +
> > +&soc {
> > +     ufshc: ufshc@c0e00000 {
> > +             compatible =3D "spacemit,k3-ufshc";
> > +             reg =3D <0x0 0xc0e00000 0x0 0x40000>;
> > +             clocks =3D <&syscon_apmu CLK_APMU_UFS_ACLK>,
> > +                      <&syscon_apmu CLK_APMU_UFS_REFCLK>;
> > +             clock-names =3D "axi", "ref_clk";
> > +             resets =3D <&syscon_apmu RESET_APMU_UFS_ACLK>;
> > +             interrupts =3D <135 IRQ_TYPE_LEVEL_HIGH>;
> > +             lanes-per-direction =3D <2>;
> > +             operating-points-v2 =3D <&ufs_opp_table>;
> > +             status =3D "disabled";
> > +
> > +             ufs_opp_table: opp-table {
> > +                     compatible =3D "operating-points-v2";
> > +
> > +                     opp-1 {
> > +                             opp-hz =3D /bits/ 64 <491520000>,
> > +                                      /bits/ 64 <19200000>;
> > +                     };
> > +             };
> > +     };
> > +};
> > diff --git a/board/spacemit/k3/MAINTAINERS b/board/spacemit/k3/MAINTAIN=
ERS
> > index c37ca985b46..f144d73edf2 100644
> > --- a/board/spacemit/k3/MAINTAINERS
> > +++ b/board/spacemit/k3/MAINTAINERS
> > @@ -7,3 +7,4 @@ F:    configs/spacemit_k3_defconfig
> >  F:   include/configs/spacemit-k3.h
> >  F:   arch/riscv/dts/spacemit-k3-binman.dtsi
> >  F:   arch/riscv/dts/spacemit-k3-u-boot.dtsi
> > +F:   arch/riscv/dts/spacemit-k3-ufshc.dtsi
> >
>
> Delete above, arbitrary dtsi file and MAINTAINERS entry are not needed.
>
> We would know from the context of the comment with description and
> mailing list link what this is, giving us both permission and context of
> when to drop this in the future. See for example U-Boot commit
> ffdf122644c9 ("riscv: dts: spacemit: k3: adopt com260/pico-itx 8gb
> memory override") which also expands in the commit log body to a link to
> the upstream LKML discussion for its purpose.
>
> -E
