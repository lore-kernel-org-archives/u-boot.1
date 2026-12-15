Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49CDF606A32C
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:21:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WMU8BAdV;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jeBmtUm3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 26EA880F74;
	Tue, 15 Dec 2026 13:21:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WSF0U9J2h7iR; Tue, 15 Dec 2026 13:21:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D39C580F5C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340871;
	b=lKB1LauHmymfokhN5E9zR5IRsbmhsw1Jr3+AceUzaX7KhEnPk21q6SRsPqyS7akmqUWQ
	 I4Avu+UH4PiXZbN1+u9pKKBBX3zU2/TqTgwtqCFWLqghfIqksHA8QoL1clx3e8uMOQBLZ
	 7RSpFF7ur67BVwCafGA6TNVbCrLH+nZ8TVLjuWdMGZ85vIXqEPqsh3HAykFzXtNsb6Xb5
	 UCKTlO3ciVH55w0MqbDzM6EbHdZiLyDnWk1VawEXpzWG4KIvk4rqWv/tIPhmRBD2tbegZ
	 BjcRK/qzS2VZQMUkyiP8JQmZ0OTSjKWuWRhPpKa4WRTnj6qw2mzC942sbHdrYIl0ALQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340871;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=3mZXtTkAKz0iQkCpCORYtQwwlKje8oMqABhmh+zk/ew=;
	b=srLxY7/fTauOutYlJ6tUs6RoCmoRIsdDg61v5GLow0TQAd/s79Rvkprzp5hb8lY9bnzz
	 AvkMqqD3PCARMwLxhmdexmmYqSoqMgizixIYqqRx0/VPO2SgmzJ/wYc3vSnhuh2k4wInd
	 wKo+91nTO+ZiRNFoozJsFoW0FePvbSfDEpJRfbVZxFAHUXnhavnaA6wGSZUWdi+LbKZUi
	 qaDdKX+wSqyJ53vU1gGd3d+JyzkbKAVC1G22oOa3HuReEl+BRtdbESRFdIGmchoJ8hzuf
	 +ZsqiCs/TEwc2GxvTureWLpAM9jez1pkt8UjxhaJKR13YLU5T45mqKEZdwzLG/L4dJg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340871;
	bh=3mZXtTkAKz0iQkCpCORYtQwwlKje8oMqABhmh+zk/ew=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WMU8BAdVlaLZH9fJ0BV1fN2sapEV5dXRAUREPh4cZD64f5Qlr9STulnWHKexzk6+w
	 LtZGpdAfDT82V+51rINS+BzuRmY5KhKtPhZ0J+71d7DLkK/PuvTctuSO0ULARbYhkM
	 60Jujzpxv8/mVncg8BFWpaVTyGCbsdfP5gsVXuQ37EUPZkthtEUWE8UKmm4hOTeYl4
	 J6Yz15PPDMzqX5DpLXZQ7f6jjg6WA9YyQZYUSctZ0sJ6mfFpn4xk2ZkFVtYuu6jZlg
	 1t7Vvd8g8at795I/KRqGm8n92yCSsnhQIG0iXI2t8ZzSZ6Rwik0ePB1Ln3jebiY41e
	 GDuohaPQQV+qw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D39C580F5C;
	Tue, 15 Dec 2026 13:21:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C646E13C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:21:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AC4E260ACF
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:21:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T_xLwKP6B7Mq for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 13:21:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 10E37608AE
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62b; helo=mail-ej1-x62b.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=jeBmtUm3
Received: from mail-ej1-x62b.google.com (mail-ej1-x62b.google.com
 [IPv6:2a00:1450:4864:20::62b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 10E37608AE
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:21:06 +0000 (UTC)
Received: by mail-ej1-x62b.google.com with SMTP id
 a640c23a62f3a-c559cc3d4a9so131386866b.3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 05:21:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797340864; x=1797945664;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3mZXtTkAKz0iQkCpCORYtQwwlKje8oMqABhmh+zk/ew=;
 b=jeBmtUm3Rh9nIs4HqZCg4hhxXEHN40CllpAarClDXrBk5mX6U9JbJTwuI7vxSQ3vIN
 EqY+K3OpqTlJC4j5nqI9aE1iw3V5t7SjENJgoy2d3+0mTq/ACQlvu8nCwT70Ug52B2ZN
 adrp+mQWUlWY4Aqc1LvKMcSxxU2gpv6yYDpWw0X97/0uZ2aFjUVwZ/JcvGfcUD0C23Te
 mpAelgl6Xc0nVbVYHtjcaGiuAsgfybwig1b3ASKpZi7xv6bqIkm2XJrU2rFb3Wtmt1LU
 pogTsDlh/QFCuJspE+A4XR2FfO8gnMgDNfSiBFv76u816JE53YS14RG+FIPonSGD4wle
 meJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797340864; x=1797945664;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3mZXtTkAKz0iQkCpCORYtQwwlKje8oMqABhmh+zk/ew=;
 b=hWFK5ayd5OB8+CLVx6TuPHHC6MPrPXhQ/75ta9vx10RObje0MMcBlnUlCEoL1/BWbu
 hzCGkYYpt5ihHO6CLQ/45vUkpYqaxKmqLPxQBTls3+kc3i9EathJlBG+buf1/uQwgJt7
 YkGt81RoBX++DoNZ2deB6GLQif/L+KqpxGXacr/dFyd4AyBYBjm0ZZKdSuDSTNosBM8V
 CNdilZe0ePhPjO8qfIyHAWesp5+aupAEbPFfRy3wjuYQOdQHVhgqFxGCYzJU2ua9DvKh
 ok4AuDblRFHddLeCMA+AnKzNn9B0Wb8f+e71KTYTKa0wJhJzFssAsjywGRqYj0uMano6
 gJAw==
X-Forwarded-Encrypted: i=1;
 AL+hErF4fWuUSzjqJh2l52Xx7w9eXDIrDlE3FtH9Uk3hULzt3ETzomdUNlfaGIT6NZ21IE7RgBdp60w=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFmkRQYsYO/JA0a9Ms8vMkLuNl8bYqUtSLHTsg/tQK5yOYRMI9N
 mKDR6ifGum8E7IE42GlZe/+FcCBoRYy3AuBC5bVHQ+kBoP2HtaFoPZVXQa7IRLKEG3q8YUWp/hU
 hVdVVQqnzRpGwz8f0Df7iolbgJeHYfA4voc/a40vb6w==
X-Gm-Gg: AZFdTZdwstg3wWJlG78pc8J2x5Xdoe2uJmJxRD9gNT2AgZMf8qFL6Y3Jk/bzRl7faWx
 EtiSV15941BctIImL4BbqBVyUGViZ13VBb+m3IKNodUW9O8QEiC9hvniqvYVdZVEnFYFUKqet1k
 cb4WENg9Eg4NJ4UfDFMmIvgn1htbS5/9n1kSBUwwOD+6V41nNErl39qGd2NzErCfllX6AbMCu94
 AeHCCGz9rigoc2uJzOqOlQhD1M5z+1n4EaIZA9GncrJGPzLgyPwmfW9dTlq61UOTVa0EFgg7bKH
 YBu5UPSE4FEVCJIFgBqyTCb0Odc2jgS/Ctk4qq2aBDXILvxFDrTIDifHkH8PCBWLBdnZtBDHYU1
 /gQx6ikqMViBIlMBByMp3jj95A86PbV81rGEWhj51H7mSUTr4PGuYK0w0JTl3eGM93kRQe0wqjG
 cy9v07bizb6vBnrvHpmi8+Kzkjd+i4lNU2vusecp0Zc8Ys1Ril/ISwGXEX
X-Received: by 2002:a17:907:7baa:b0:c55:53d9:bd53 with SMTP id
 a640c23a62f3a-c564b28c4d0mr196253266b.31.1797340864010; Tue, 15 Dec 2026
 05:21:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211-k3-pico-itx-add-ufs-support-v3-0-5623243c47e6@baylibre.com>
 <20261211-k3-pico-itx-add-ufs-support-v3-5-5623243c47e6@baylibre.com>
 <20261211111231-GKD230918@kernel.org>
 <CAEHHSvZVzubDsWmJKQThS2N03coXKaGDtzGfuxRfpp6=JQUUsA@mail.gmail.com>
 <20261211215628-GKB233071@kernel.org>
 <796b5212-bc8a-4216-9d76-ebfb2739d832@freeshell.de>
 <20261213053337-GKA253862@kernel.org>
In-Reply-To: <20261213053337-GKA253862@kernel.org>
From: Julien Stephan <jstephan@baylibre.com>
Date: Tue, 15 Dec 2026 14:21:25 +0100
X-Gm-Features: Aa3M54rSzolTFOcd8APYlHqB4H0u5CT-Y0cA5RBp8gHojHCsDY6kBTXfCTFMCl0
Message-ID: <CAEHHSvbhU+fumHDShtxmh2X64D5kVx0xvOXXuGP3cFGBwpKUeA@mail.gmail.com>
Subject: Re: [PATCH v3 5/6] riscv: dts: spacemit: k3: add com260/pico-itx UFS
 host controller
To: Yixun Lan <dlan@kernel.org>
Cc: E Shattow <e@freeshell.de>, u-boot@lists.u-boot-project.org,
 Yao Zi <me@ziyao.cc>, 
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>,
 Bhupesh Sharma <bhupesh.linux@gmail.com>, 
 Neha Malcom Francis <n-francis@ti.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Guillaume La Roque <glaroque@baylibre.com>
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

Le dim. 13 d=C3=A9c. 2026 =C3=A0 06:33, Yixun Lan <dlan@kernel.org> a =C3=
=A9crit :
>
> Hi E Shattow, Julien,
>
> On 19:20 Sat 12 Dec     , E Shattow wrote:
> > Hi Julien and Yixun,
> >
> > On 12/11/26 13:56, Yixun Lan wrote:
> > > Hi Julien,
> > >
> > > On 14:28 Fri 11 Dec     , Julien Stephan wrote:
> > >> Hi Yixun,
> > >>
> > >>
> > >> Le ven. 11 d=C3=A9c. 2026 =C3=A0 12:12, Yixun Lan <dlan@kernel.org> =
a =C3=A9crit :
> > >>>
> > >>> Hi Julien,
> > >>>
> > >>> On 11:11 Fri 11 Dec     , Julien Stephan wrote:
> > >>>> Adopt [1] "riscv: dts: spacemit: k3: Add UFS support" until it lan=
ds in
> > >>>> dts/upstream, and enable it on the CoM260 and Pico-ITX boards.
> > >>>>
> > >>>> Only tested on the Pico-ITX.
> > >>>>
> > >>>> Link: https://lore.kernel.org/all/20261203-08-k3-ufs-add-dts-v6-1-=
8e0fe7290c6c@kernel.org/ [1]
> > >>>> Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
> > >>>> Tested-by: Guillaume La Roque <glaroque@baylibre.com>
> > >>>> Signed-off-by: Julien Stephan <jstephan@baylibre.com>
> > >>>
> > >>> I'd be fine to accept device tree info into U-Boot specific DTSI fi=
le,
> > >>> we could clean up once it lands into dts/upstream. Although I have =
some
> > >>> minor comments, but with or without fixed, you can add
> > >>>
> > >>> Reviewed-by: Yixun Lan <dlan@kernel.org>
> > >>>
> > >>>> ---
> > >>>>  arch/riscv/dts/k3-com260-ifx-u-boot.dtsi | 29 +++++++++++++++++++=
++++++++++
> > >>>>  arch/riscv/dts/k3-pico-itx-u-boot.dtsi   | 29 +++++++++++++++++++=
++++++++++
> > >>>>  2 files changed, 58 insertions(+)
> > >>>>
> > >>>> diff --git a/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi b/arch/riscv=
/dts/k3-com260-ifx-u-boot.dtsi
> > >>>> index cce42122a01..a456f367589 100644
> > >>>> --- a/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi
> > >>>> +++ b/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi
> > >>>> @@ -7,3 +7,32 @@
> > >>>>   * riscv: dts: spacemit: k3: use com260 8gb memory configuration
> > >>>>   */
> > >>>>  / { memory@100000000 { reg =3D <0x1 0x00000000 0x2 0x00000000>; }=
; };
> > >>>> +
> > >>> ..
> > >>>> +/* https://lore.kernel.org/all/20261203-08-k3-ufs-add-dts-v6-1-8e=
0fe7290c6c@kernel.org/
> > >>>> + * riscv: dts: spacemit: k3: Add UFS support
> > >>>> + */
> > >>> I would drop above comment, already mentioned in commit message, qu=
ite redundant
> > >>>
> > >>
> > >> I prefer to keep it, to be consistent with the node just above. Anyw=
ay, it will
> > >> go away when upstream is merged and sync
> > > Yes, it will go away, not really a big problem..
> > >
> > >>>> +&soc {
> > >>>> +     ufshc: ufshc@c0e00000 {
> > >>>> +             compatible =3D "spacemit,k3-ufshc";
> > >>>> +             reg =3D <0x0 0xc0e00000 0x0 0x40000>;
> > >>>> +             clocks =3D <&syscon_apmu CLK_APMU_UFS_ACLK>,
> > >>>> +                      <&syscon_apmu CLK_APMU_UFS_REFCLK>;
> > >>>> +             clock-names =3D "axi", "ref_clk";
> > >>>> +             resets =3D <&syscon_apmu RESET_APMU_UFS_ACLK>;
> > >>>> +             interrupts =3D <135 IRQ_TYPE_LEVEL_HIGH>;
> > >>>> +             lanes-per-direction =3D <2>;
> > >>>> +             operating-points-v2 =3D <&ufs_opp_table>;
> > >>>> +             status =3D "disabled";
> > >>>> +
> > >>>> +             ufs_opp_table: opp-table {
> > >>>> +                     compatible =3D "operating-points-v2";
> > >>>> +
> > >>>> +                     opp-1 {
> > >>>> +                             opp-hz =3D /bits/ 64 <491520000>,
> > >>>> +                                      /bits/ 64 <19200000>;
> > >>>> +                     };
> > >>>> +             };
> > >>>> +     };
> > >>>> +};
> > >>>> +
> > >>> ..
> > >>>> +&ufshc { status =3D "okay"; };
> > >>> why not merged into original "ufshc@c0e00000" section?
> > >>> it's kind of tedious to override in same dts file
> > >>
> > >> When the original "ufshc@c0e00000" will be merged upstream,
> > >> it should be deleted from this file, but we do want to keep the stat=
us =3D "okay"
> > >> override. That's the reason why I keep it outside.
> > > No worth to keep "status =3D okay" outside, it will be merged into
> > > dts/upstream too, once the sync is done, it will also go away..
> > >
> > >>
> > >>>
> > >>>> diff --git a/arch/riscv/dts/k3-pico-itx-u-boot.dtsi b/arch/riscv/d=
ts/k3-pico-itx-u-boot.dtsi
> > >>>> index 8995d5e137e..7924699b74f 100644
> > >>>> --- a/arch/riscv/dts/k3-pico-itx-u-boot.dtsi
> > >>>> +++ b/arch/riscv/dts/k3-pico-itx-u-boot.dtsi
> > >>>> @@ -7,3 +7,32 @@
> > >>>>   * riscv: dts: spacemit: k3: use pico-itx 8gb memory configuratio=
n
> > >>>>   */
> > >>>>  / { memory@100000000 { reg =3D <0x1 0x00000000 0x2 0x00000000>; }=
; };
> > >>>> +
> > >>>> +/* https://lore.kernel.org/all/20261203-08-k3-ufs-add-dts-v6-1-8e=
0fe7290c6c@kernel.org/
> > >>>> + * riscv: dts: spacemit: k3: Add UFS support
> > >>>> + */
> > >>>> +&soc {
> > >>>> +     ufshc: ufshc@c0e00000 {
> > >>>> +             compatible =3D "spacemit,k3-ufshc";
> > >>>> +             reg =3D <0x0 0xc0e00000 0x0 0x40000>;
> > >>>> +             clocks =3D <&syscon_apmu CLK_APMU_UFS_ACLK>,
> > >>>> +                      <&syscon_apmu CLK_APMU_UFS_REFCLK>;
> > >>>> +             clock-names =3D "axi", "ref_clk";
> > >>>> +             resets =3D <&syscon_apmu RESET_APMU_UFS_ACLK>;
> > >>>> +             interrupts =3D <135 IRQ_TYPE_LEVEL_HIGH>;
> > >>>> +             lanes-per-direction =3D <2>;
> > >>>> +             operating-points-v2 =3D <&ufs_opp_table>;
> > >>>> +             status =3D "disabled";
> > >>>> +
> > >>>> +             ufs_opp_table: opp-table {
> > >>>> +                     compatible =3D "operating-points-v2";
> > >>>> +
> > >>>> +                     opp-1 {
> > >>>> +                             opp-hz =3D /bits/ 64 <491520000>,
> > >>>> +                                      /bits/ 64 <19200000>;
> > >>>> +                     };
> > >>>> +             };
> > >>>> +     };
> > >>>> +};
> > >>>> +
> > >>>> +&ufshc { status =3D "okay"; };
> > >>> There are some duplications, does it work if putting the ufshc node=
 into
> > >>> arch/riscv/dts/spacemit-k3-u-boot.dtsi ?
> > >>>
> > >>
> > >> As explained in a reply to E Shattow (v1),  I tried putting the node=
 in
> > >> spacemit-k3-u-boot.dtsi with only the status override in the board f=
iles, but
> > >> it does not build: cmd_dtc in scripts/Makefile.lib appends the autom=
atic board
> > >> -u-boot.dtsi first and CONFIG_DEVICE_TREE_INCLUDES after it, so dtc =
hits &ufshc
> > >> before the label is defined.
> > >>
> > > Indeed, I saw the error too.. One solution or workaround I can think =
of, to
> > > reduce the duplication, simply put the node in spacemit-k3-u-boot.dts=
i but
> > > configure it with status enabled, you can just drop the line of "stat=
us =3D ..",
> > > as no status property means implicitly enabled..
> > >
> > >> Having the status override in the board files, seems the correct pla=
ce
> > >> to me IMHO
> > >> (and a request from E Shattow).
> > >>
> > >
> >
> > You are correct in regard to the order is not as what I remembered. The
> > way to preserve the order compared to the series proposed to LKML is a
> > device tree keyword for "if this does not exist yet" to set status=3D
> > <whatever status is in proposed LKML patch for k3.dtsi; i.e. "disabled"=
>
> > to spacemit-k3-u-boot.dtsi and then in each board file set this node
> > fully qualified and not as a label reference "status=3Dokay". In the po=
int
> > of view with U-Boot build process the per-board dts doesn't know this
> > label yet and we don't want any "status=3Ddisabled" in the later-proces=
sed
> > override spacemit-k3-u-boot.dtsi to override the per-board override
> > -u-boot.dtsi file(s)' status property.
> >
> Right, that's the label sync issue, I wouldn't worry much about it.
> Or say, it should be addressed in another independent thread.
>
> > There is an alternative which is to collect testing and such, and then
> > wait for a proper cherry-picked commit from devicetree-rebasing. I
> >
> I'd rather not wait for the cherry-pick, it would just slow down the
> developement, and delay release to user. Currently, the DT compatible
> is Acked by device tree maintainer, so likely it won't change. Having
> U-Boot specific dtsi override (arch/riscv/dts/*.dtsi) will ensure
> the DTS continue to work properly even afer dts/upstream synced.
>
> The only downside is we have to put more efforts to take care DT,
> to keep it sync with upstream, but that's Ok..
>
> > intend that we can get experience of not having to wait for
> > devicetree-rebasing so development turnaround time is faster and less
> I agree
>
> > annoying, however, but the U-Boot build process (concerning device tree
> > build ordering) is not simple to extend. I consider the external DTS
> > compilation series proposed by Vincent Jardin [2] as one possible lever
> > that can be useful. The overall issue I see is to gain experience from
> > these situations and then to write documentation for the benefit of the
> > next person that would like to be guided and provided with examples of
> > common situations and the steps for forward progress; of course
> > elsewhere as a future topic of documentation referring to what we learn
> > here now.
> >
> > 2: https://lore.kernel.org/u-boot/20261121120445.3795725-1-vjardin@free=
.fr/
> >
> > I am not sure what will be the schedule of the SpacemiT K3 UFS series i=
n
> > Linux, or the dts additions that would follow it.
> >
> I've pinged UFS maintainer for inclusion to v7.5, but likely chance is
> low. Anyway, I'd perfer to de-couple these two things..
>
> > The core of my "changes requested" ask is to align with the upstream
> > series which has not broadly set "status =3D okay" for the UFS peripher=
al
> > and it is instead acting on per-board dts enablement. You've
> Shouldn't be a problem, as this patch will eventually get away once
> sync with dts/upstream. Either Julien's current version or my proposal
> should work fine (even with dts/upstream synced).
>
> > acknowledged as much, and so I trust you'll figure out which way to go
> > forward with this that the intent in U-Boot matches that of upstream.
> > Thanks very much for your patience and attention to that ask from me.
> >
> Also, thank you for your knowledge and contribution.
>
> I don't want to be too nitpicking about this patch, Julien, let me know
> if you will spin one more version? Let's just move forward.
>
>

Hi E Shattow and Yixun,

Thank you both for the feedback.

Yixun, if it's works for you, I am not going to do a new version.
There are only a few trailers to retrieve. I guess you can collect
them while applying?

Thank you!

Cheers
Julien
> --
> Yixun Lan (dlan)
