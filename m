Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A0BF606A31D
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 13:28:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GgMEGCoj;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iLJTvZ7h
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B5D9660AB2;
	Fri, 11 Dec 2026 13:28:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s3WtJNHOUdcQ; Fri, 11 Dec 2026 13:28:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 76D4C60AAC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796995695;
	b=hWpdLI8I0LJjpK0M51THiSmklkbKITqAm1Jk0/wDWez38gi8Ek/HORPBPm91SuCe2gR8
	 Q93Ztn87lT5fjO1hlOqz48VaUaOF5fz+ebOBR7o+Jb3L62jfiNoZ5BHk1oz7+7niLC/ay
	 NQ28vwX7peaoUz8soJdlH8dXn+9HQiwcb/LSXmwSpvsYlwRcR+3GsRcIyMyrIvYfbCNdN
	 NkX1ZaLBGVM34yORwja76jJNTwCwTXg7SUUzd4BEZaNXwRhgNcW2jyGqYOSTD8ljCGCxm
	 2cFHw6CoxdIjgYdhYO/nsSc6i0xU+ixDH9MDoHZj1H7B9/9zu4olEKo+WHAReR+ULoQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796995695;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=xd207aMGAHm8+ZN7xu6PMkKF6YfX8f3EruR2kuNkCXc=;
	b=rZU1fXFXHXfAL6OrtIQjf65fxLbJV+IxJ83IAvIxSdEOPAHW7URfKkjIRTN/uOMboGT+
	 ND8H3EXSG7oCk063J1HHJPCLamKBkvTT43gN8/6dSqbIjy1PDB8oTdCyOHa/UOWBqDUHs
	 mBdIGSW4y53jM/u9Jvm1RSyj716NA2NYmZ81OJzEH37DNnNgfUwJ55CB0DLnHdSheUjaq
	 cHtE6XrbAPFkwc4SDx9S8+ggYGec3YpnQCh/rCzyiqxKjcCjmXze9p3aqB7v5ynwHVE8J
	 V8GpgX7nKu5JTWc5djEu3/U2mN2Tec2EbrkmRSDeYhlePC7KieTKRt6UYUc1x/kcm/A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796995695;
	bh=xd207aMGAHm8+ZN7xu6PMkKF6YfX8f3EruR2kuNkCXc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GgMEGCojc0gZyKN2XNUfcKcTAMkzlRFnmKsz66d5ZjTGCRfkSGAOyyhKMbefzjsql
	 Mlo7jHufYNJ65hXtdQo/YglUR4pvvgcN9Ak1vZclBdEgUsQDpMNanE/o1b3d++JQwI
	 OZFhJhuVwGKuZq7ZmpvFhaC4ZL9Bt2p9g2zXwe3SNPz941ssM0+PvonGgtHq9sP0Yj
	 Fea1jiWuUckd0ttPFPrAo+EP0mMi7NPWIfcctqIfhCt1F31hjgTFZreiOMf5O/s/vA
	 UMj+Mf6gkEoKeI1/c/Hb/FLOmzhucOg1sLjBgEEKzPTfHhLn0KhW3htTvd+BQPIMup
	 r9VLHD3YIXWgQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 76D4C60AAC;
	Fri, 11 Dec 2026 13:28:15 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 786CF2FF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:28:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 75E0040505
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:28:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YaXz4dFlTFld for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 13:28:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1A140404F2
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=iLJTvZ7h
Received: from mail-ej1-x62d.google.com (mail-ej1-x62d.google.com
 [IPv6:2a00:1450:4864:20::62d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1A140404F2
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:28:11 +0000 (UTC)
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c5235be7be9so106733966b.2
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 05:28:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796995689; x=1797600489;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=xd207aMGAHm8+ZN7xu6PMkKF6YfX8f3EruR2kuNkCXc=;
 b=iLJTvZ7hWUGe6w8KX+vP8cXwOz4lLHRjacNlauQn7BVKLxdxdJQW+QQcrqbnPZHL2q
 ccHK5kOPKNurn8cqvQxsrC1FIlbQEJcTn7pFeG6H0HYoEKJZPhj/69LOKTNVAKoUxxnL
 hl2cISdKb3E0Kkb6dACW0U+qUPtn1hg03ktMQNK+86ksGrNHu3Dr/xB/4l9ZjxJZdCwL
 SaEVs5jaNF6ts0E51s67U1lKpReMkLM8naNgOlTkBe9JqVKcWVk1zZe5Oifh8H6663ji
 jRip/XVXgDFKM1emrnnlEK5eO05PP1Gr7Qs59Daxhq81tP+tqnA8caKfc9uVn5W2Ry56
 S0Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796995689; x=1797600489;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xd207aMGAHm8+ZN7xu6PMkKF6YfX8f3EruR2kuNkCXc=;
 b=khPMzXpGlcMpprUgQA3RjhCIUQ+F+L6TMdN/hPUNILC6LgGt8Gh1+XQsqMXprfSNOm
 fZS5NEYZgYo/cPuIo4oEPGoEumr5a1IkW7PqrGbEamOumdozzkAXTj0OikuedmiBPTzo
 917/JDAo7SxyNkc+SjAORWBINOhlx8YPHfou7VZ3XXWs036V5sxcUh4VGZAEnnTGB3g6
 1w6CPU+vf4FgNqtxeGEnLThkAhtuwPehs7SaxRgocazvkSGSWYbCWcY/dJnwCuYIOOmL
 p2IUp3mx8/BaZGPLZcDOzXvPeIqZxXshi6m0xglLzBTqGRILrm+PPcekcMvwaq4oBIrT
 Mqew==
X-Gm-Message-State: APuU4Z+qGqP8B6nZB4HPBUyRKvRCq6F89Kb9uzOQyMvffGtKHOM1aZdQ
 Lu5CZkHuxkWtAoBF1ZPfvt5YAl86bVacVQraaXRQ78cYN5bfwQca/t+tU2RjOTw1oHOnqL5xPDr
 kq8FXU/CuvECzWkYIh5NlCYXSLcW4OU/QGSbqB/ylIw==
X-Gm-Gg: AZFdTZf7XknusM5zPCFBeRgKW7WTc8dnrkozXwNLpYuYO9cUJEM4pSeN6/ctWhpmCKs
 Fix+b2H57/WyARCmzS1+U9m1dmS6ji0rQBDiZ0SDk4xtPXQrEJSpGljS51KWbYk5vf5C90LTYkw
 2R1XKrzR14qYf0dz6ra+no+/JEJvnvAadoggMNazMbjOk6exZqAuDrr8Wtz5mPFtmW2BGJqw+zi
 8wmXc280aB2w2C9onN0Z4aBHaDrbOY2+NFb2bzDfdXuHjRyfdAB3hMY0Uc5Ksd2vKHyTOfR5cwo
 XIj63LInm2Z0TYGQS4uS620+RI0/XYFl0WsG6b9ibfY/Mbrbzx7rZ1tDJom40h0zpTR0DzenZXh
 i2/+GV2c6mk88AemJr7Ciaiw972vtI07jw3czRFPpYixijii6TNVOyyruWT789XLPlz8nJM6FGI
 uHoHe+rTNIs2DKAH0IOBJ7bT0PHShtvK4v0LJwX0KKtsbbgZjRRvGIsau8
X-Received: by 2002:a17:907:3e0a:b0:c55:c939:6ddf with SMTP id
 a640c23a62f3a-c55d1218664mr201007166b.40.1796995689377; Fri, 11 Dec 2026
 05:28:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211-k3-pico-itx-add-ufs-support-v3-0-5623243c47e6@baylibre.com>
 <20261211-k3-pico-itx-add-ufs-support-v3-5-5623243c47e6@baylibre.com>
 <20261211111231-GKD230918@kernel.org>
In-Reply-To: <20261211111231-GKD230918@kernel.org>
From: Julien Stephan <jstephan@baylibre.com>
Date: Fri, 11 Dec 2026 14:28:29 +0100
X-Gm-Features: Aa3M54pGtVQt-HQDm2WgTSKbM37O-dCdBWmH5E_X_1t9HTcmVu8hc1nCcRg6IiE
Message-ID: <CAEHHSvZVzubDsWmJKQThS2N03coXKaGDtzGfuxRfpp6=JQUUsA@mail.gmail.com>
Subject: Re: [PATCH v3 5/6] riscv: dts: spacemit: k3: add com260/pico-itx UFS
 host controller
To: Yixun Lan <dlan@kernel.org>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>,
 E Shattow <e@freeshell.de>, Neil Armstrong <neil.armstrong@linaro.org>,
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

Hi Yixun,


Le ven. 11 d=C3=A9c. 2026 =C3=A0 12:12, Yixun Lan <dlan@kernel.org> a =C3=
=A9crit :
>
> Hi Julien,
>
> On 11:11 Fri 11 Dec     , Julien Stephan wrote:
> > Adopt [1] "riscv: dts: spacemit: k3: Add UFS support" until it lands in
> > dts/upstream, and enable it on the CoM260 and Pico-ITX boards.
> >
> > Only tested on the Pico-ITX.
> >
> > Link: https://lore.kernel.org/all/20261203-08-k3-ufs-add-dts-v6-1-8e0fe=
7290c6c@kernel.org/ [1]
> > Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
> > Tested-by: Guillaume La Roque <glaroque@baylibre.com>
> > Signed-off-by: Julien Stephan <jstephan@baylibre.com>
>
> I'd be fine to accept device tree info into U-Boot specific DTSI file,
> we could clean up once it lands into dts/upstream. Although I have some
> minor comments, but with or without fixed, you can add
>
> Reviewed-by: Yixun Lan <dlan@kernel.org>
>
> > ---
> >  arch/riscv/dts/k3-com260-ifx-u-boot.dtsi | 29 ++++++++++++++++++++++++=
+++++
> >  arch/riscv/dts/k3-pico-itx-u-boot.dtsi   | 29 ++++++++++++++++++++++++=
+++++
> >  2 files changed, 58 insertions(+)
> >
> > diff --git a/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi b/arch/riscv/dts/=
k3-com260-ifx-u-boot.dtsi
> > index cce42122a01..a456f367589 100644
> > --- a/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi
> > +++ b/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi
> > @@ -7,3 +7,32 @@
> >   * riscv: dts: spacemit: k3: use com260 8gb memory configuration
> >   */
> >  / { memory@100000000 { reg =3D <0x1 0x00000000 0x2 0x00000000>; }; };
> > +
> ..
> > +/* https://lore.kernel.org/all/20261203-08-k3-ufs-add-dts-v6-1-8e0fe72=
90c6c@kernel.org/
> > + * riscv: dts: spacemit: k3: Add UFS support
> > + */
> I would drop above comment, already mentioned in commit message, quite re=
dundant
>

I prefer to keep it, to be consistent with the node just above. Anyway, it =
will
go away when upstream is merged and sync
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
> > +
> ..
> > +&ufshc { status =3D "okay"; };
> why not merged into original "ufshc@c0e00000" section?
> it's kind of tedious to override in same dts file

When the original "ufshc@c0e00000" will be merged upstream,
it should be deleted from this file, but we do want to keep the status =3D =
"okay"
override. That's the reason why I keep it outside.

>
> > diff --git a/arch/riscv/dts/k3-pico-itx-u-boot.dtsi b/arch/riscv/dts/k3=
-pico-itx-u-boot.dtsi
> > index 8995d5e137e..7924699b74f 100644
> > --- a/arch/riscv/dts/k3-pico-itx-u-boot.dtsi
> > +++ b/arch/riscv/dts/k3-pico-itx-u-boot.dtsi
> > @@ -7,3 +7,32 @@
> >   * riscv: dts: spacemit: k3: use pico-itx 8gb memory configuration
> >   */
> >  / { memory@100000000 { reg =3D <0x1 0x00000000 0x2 0x00000000>; }; };
> > +
> > +/* https://lore.kernel.org/all/20261203-08-k3-ufs-add-dts-v6-1-8e0fe72=
90c6c@kernel.org/
> > + * riscv: dts: spacemit: k3: Add UFS support
> > + */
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
> > +
> > +&ufshc { status =3D "okay"; };
> There are some duplications, does it work if putting the ufshc node into
> arch/riscv/dts/spacemit-k3-u-boot.dtsi ?
>

As explained in a reply to E Shattow (v1),  I tried putting the node in
spacemit-k3-u-boot.dtsi with only the status override in the board files, b=
ut
it does not build: cmd_dtc in scripts/Makefile.lib appends the automatic bo=
ard
-u-boot.dtsi first and CONFIG_DEVICE_TREE_INCLUDES after it, so dtc hits &u=
fshc
before the label is defined.

Having the status override in the board files, seems the correct place
to me IMHO
(and a request from E Shattow).

Cheers
Julien

> --
> Yixun Lan (dlan)
