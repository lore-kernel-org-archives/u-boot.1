Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5066606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 21:56:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DpTKldQ4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SfJAi2Ti
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8C8E840C51;
	Fri, 11 Dec 2026 21:56:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k_NRIGA91gVm; Fri, 11 Dec 2026 21:56:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BF96340C54
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797026193;
	b=K/Ae9FK1GuCwA2ktf8J+LZBqPQFHeVyFBPtxLmemEeKE83YeqdXsfA/ixvKx8XQ7JMEF
	 SNU64Zcaf+3VyIy30LZQqExeETFFKMkTJfGnHzRBC6aqgq9j0XRxLgdTH3BiIIdgUovkh
	 Z/GUjcobZER0S6q7oUldlpUEa2hTQcGYxTC0WqFoGOkrSySvINmh9dk2J9+Wo1gr2MF7m
	 ZXXW98WFTtQZIZYLmWxW3MBiHk9P6jJlnA/dgAiBHtvrlrkt6uR4VaJpgz7auxw0z6R60
	 gjRv85ozGUe24EHAFLGS6ZCpWwEqpJS51vxglc8e0QFYa7rWs1mTiNBKNr/dsnUCESA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797026193;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Pyx+y6aZQPl9j/nAKq80CnGoyqlreA1HGh7BgjQGQ2E=;
	b=BTFTGMndBb+AeDCddkg2htm5ADaOtE/m78Adm3u6/CKaU2ISNMO8UZ2XniXkujL72r0i
	 mBbUbGrSmaeGZk34ZnzJzrIJGpcmAV2lRAjQZ/ewqMwDrpYd0Q9BAiVh9H1T9LMy/OVKk
	 +PCZZA8p4hLsDlXGhFpT2TxlTLSK698pO1ZwDXWtzzf679TADXsruITnhvDysxEAwE1jJ
	 bdbjQQKqm+pxqvLWM577gw+gwol1gzdmFVg4XZnK+KwZYr+6IxvG+PLnFMMii7Yz0D9Tw
	 F4iBnfO6YhrcNfgpWn3QFBm+gtkHiJanrkvYZbjbHto7OMUhMlTqAwrVHweAKX9V2/Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797026193;
	bh=Pyx+y6aZQPl9j/nAKq80CnGoyqlreA1HGh7BgjQGQ2E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DpTKldQ4P0liOn5YGW+0IxT9O6JGXDW7uXXlYMBSVb71CEphYBeQfHAqrmeo2y9GC
	 e/gYkMBp6zqxABlibmwCV2zIBXKDNNVl5QADgn+3iiFmSDkiJC19s0kUkuXDJXD5Nk
	 WtsnVai9LNypKoCbMWa3XIdy2szCb9wC7vjTFE10Wae6vwZyKMhD7DUGFk0zXbO+ek
	 bRMefN6y9AoxVNF+OaY8BY6gGIFIAsLBPATlP0sbL24lqBC3DkRUhowhMrUJTW+3QJ
	 n218tsuNfRzJJFQTXj3Ms0Zg/Pn3uB5JFcQk/9/a9FQfSAvkSG1YK1jpPD6pOQJhut
	 cDLeYAdWJ1YBA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BF96340C54;
	Fri, 11 Dec 2026 21:56:33 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 96453F3
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 21:56:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9383B812E7
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 21:56:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sdtGOVU2uZip for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 21:56:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 912DD812BC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=SfJAi2Ti
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 912DD812BC
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 21:56:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DBD9F404A8;
 Fri, 11 Dec 2026 21:56:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BC911F01562;
 Fri, 11 Dec 2026 21:56:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797026190;
 bh=Pyx+y6aZQPl9j/nAKq80CnGoyqlreA1HGh7BgjQGQ2E=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=SfJAi2TiWEroSIvV/zsdQzyqUY2M9fVcB9wSW5fD7eq2Hoym5S7DIM5gDRU/1l/JD
 OrwDsvX6JqNXpJ1sj/VF1pTK4tBbYS19GRDIl+wmnmGT8k0ziFcol7AC0op8i5SFo6
 Y245if3RSTtBhFvXjYnC1GjhNXAOBXKhug2l9AIIe9n0+J6lw1W6XMQGm3i3kb/sDJ
 LtS+JOVwyO/wa6BfP08D8P2laOD5P0tftszI5GXhLO8E1T41WXFfErEgBmVzbxXgSS
 BHFhqy+qij+YjsyybpCA1BAT5AtEkqkWDauq3XymLiI0kpzWf/OCcWGLnFLlIHr2Jn
 T2R8F8V3yYrGw==
Date: Fri, 11 Dec 2026 21:56:28 +0000
From: Yixun Lan <dlan@kernel.org>
To: Julien Stephan <jstephan@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>,
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>,
 E Shattow <e@freeshell.de>, Neil Armstrong <neil.armstrong@linaro.org>,
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>,
 Johan Jonker <jbx6244@gmail.com>, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>,
 Guillaume La Roque <glaroque@baylibre.com>
Subject: Re: [PATCH v3 5/6] riscv: dts: spacemit: k3: add com260/pico-itx UFS
 host controller
Message-ID: <20261211215628-GKB233071@kernel.org>
References: <20261211-k3-pico-itx-add-ufs-support-v3-0-5623243c47e6@baylibre.com>
 <20261211-k3-pico-itx-add-ufs-support-v3-5-5623243c47e6@baylibre.com>
 <20261211111231-GKD230918@kernel.org>
 <CAEHHSvZVzubDsWmJKQThS2N03coXKaGDtzGfuxRfpp6=JQUUsA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAEHHSvZVzubDsWmJKQThS2N03coXKaGDtzGfuxRfpp6=JQUUsA@mail.gmail.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julien,

On 14:28 Fri 11 Dec     , Julien Stephan wrote:
> Hi Yixun,
> 
> 
> Le ven. 11 déc. 2026 à 12:12, Yixun Lan <dlan@kernel.org> a écrit :
> >
> > Hi Julien,
> >
> > On 11:11 Fri 11 Dec     , Julien Stephan wrote:
> > > Adopt [1] "riscv: dts: spacemit: k3: Add UFS support" until it lands in
> > > dts/upstream, and enable it on the CoM260 and Pico-ITX boards.
> > >
> > > Only tested on the Pico-ITX.
> > >
> > > Link: https://lore.kernel.org/all/20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@kernel.org/ [1]
> > > Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
> > > Tested-by: Guillaume La Roque <glaroque@baylibre.com>
> > > Signed-off-by: Julien Stephan <jstephan@baylibre.com>
> >
> > I'd be fine to accept device tree info into U-Boot specific DTSI file,
> > we could clean up once it lands into dts/upstream. Although I have some
> > minor comments, but with or without fixed, you can add
> >
> > Reviewed-by: Yixun Lan <dlan@kernel.org>
> >
> > > ---
> > >  arch/riscv/dts/k3-com260-ifx-u-boot.dtsi | 29 +++++++++++++++++++++++++++++
> > >  arch/riscv/dts/k3-pico-itx-u-boot.dtsi   | 29 +++++++++++++++++++++++++++++
> > >  2 files changed, 58 insertions(+)
> > >
> > > diff --git a/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi b/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi
> > > index cce42122a01..a456f367589 100644
> > > --- a/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi
> > > +++ b/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi
> > > @@ -7,3 +7,32 @@
> > >   * riscv: dts: spacemit: k3: use com260 8gb memory configuration
> > >   */
> > >  / { memory@100000000 { reg = <0x1 0x00000000 0x2 0x00000000>; }; };
> > > +
> > ..
> > > +/* https://lore.kernel.org/all/20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@kernel.org/
> > > + * riscv: dts: spacemit: k3: Add UFS support
> > > + */
> > I would drop above comment, already mentioned in commit message, quite redundant
> >
> 
> I prefer to keep it, to be consistent with the node just above. Anyway, it will
> go away when upstream is merged and sync
Yes, it will go away, not really a big problem..

> > > +&soc {
> > > +     ufshc: ufshc@c0e00000 {
> > > +             compatible = "spacemit,k3-ufshc";
> > > +             reg = <0x0 0xc0e00000 0x0 0x40000>;
> > > +             clocks = <&syscon_apmu CLK_APMU_UFS_ACLK>,
> > > +                      <&syscon_apmu CLK_APMU_UFS_REFCLK>;
> > > +             clock-names = "axi", "ref_clk";
> > > +             resets = <&syscon_apmu RESET_APMU_UFS_ACLK>;
> > > +             interrupts = <135 IRQ_TYPE_LEVEL_HIGH>;
> > > +             lanes-per-direction = <2>;
> > > +             operating-points-v2 = <&ufs_opp_table>;
> > > +             status = "disabled";
> > > +
> > > +             ufs_opp_table: opp-table {
> > > +                     compatible = "operating-points-v2";
> > > +
> > > +                     opp-1 {
> > > +                             opp-hz = /bits/ 64 <491520000>,
> > > +                                      /bits/ 64 <19200000>;
> > > +                     };
> > > +             };
> > > +     };
> > > +};
> > > +
> > ..
> > > +&ufshc { status = "okay"; };
> > why not merged into original "ufshc@c0e00000" section?
> > it's kind of tedious to override in same dts file
> 
> When the original "ufshc@c0e00000" will be merged upstream,
> it should be deleted from this file, but we do want to keep the status = "okay"
> override. That's the reason why I keep it outside.
No worth to keep "status = okay" outside, it will be merged into
dts/upstream too, once the sync is done, it will also go away..

> 
> >
> > > diff --git a/arch/riscv/dts/k3-pico-itx-u-boot.dtsi b/arch/riscv/dts/k3-pico-itx-u-boot.dtsi
> > > index 8995d5e137e..7924699b74f 100644
> > > --- a/arch/riscv/dts/k3-pico-itx-u-boot.dtsi
> > > +++ b/arch/riscv/dts/k3-pico-itx-u-boot.dtsi
> > > @@ -7,3 +7,32 @@
> > >   * riscv: dts: spacemit: k3: use pico-itx 8gb memory configuration
> > >   */
> > >  / { memory@100000000 { reg = <0x1 0x00000000 0x2 0x00000000>; }; };
> > > +
> > > +/* https://lore.kernel.org/all/20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@kernel.org/
> > > + * riscv: dts: spacemit: k3: Add UFS support
> > > + */
> > > +&soc {
> > > +     ufshc: ufshc@c0e00000 {
> > > +             compatible = "spacemit,k3-ufshc";
> > > +             reg = <0x0 0xc0e00000 0x0 0x40000>;
> > > +             clocks = <&syscon_apmu CLK_APMU_UFS_ACLK>,
> > > +                      <&syscon_apmu CLK_APMU_UFS_REFCLK>;
> > > +             clock-names = "axi", "ref_clk";
> > > +             resets = <&syscon_apmu RESET_APMU_UFS_ACLK>;
> > > +             interrupts = <135 IRQ_TYPE_LEVEL_HIGH>;
> > > +             lanes-per-direction = <2>;
> > > +             operating-points-v2 = <&ufs_opp_table>;
> > > +             status = "disabled";
> > > +
> > > +             ufs_opp_table: opp-table {
> > > +                     compatible = "operating-points-v2";
> > > +
> > > +                     opp-1 {
> > > +                             opp-hz = /bits/ 64 <491520000>,
> > > +                                      /bits/ 64 <19200000>;
> > > +                     };
> > > +             };
> > > +     };
> > > +};
> > > +
> > > +&ufshc { status = "okay"; };
> > There are some duplications, does it work if putting the ufshc node into
> > arch/riscv/dts/spacemit-k3-u-boot.dtsi ?
> >
> 
> As explained in a reply to E Shattow (v1),  I tried putting the node in
> spacemit-k3-u-boot.dtsi with only the status override in the board files, but
> it does not build: cmd_dtc in scripts/Makefile.lib appends the automatic board
> -u-boot.dtsi first and CONFIG_DEVICE_TREE_INCLUDES after it, so dtc hits &ufshc
> before the label is defined.
> 
Indeed, I saw the error too.. One solution or workaround I can think of, to
reduce the duplication, simply put the node in spacemit-k3-u-boot.dtsi but
configure it with status enabled, you can just drop the line of "status = ..",
as no status property means implicitly enabled..

> Having the status override in the board files, seems the correct place
> to me IMHO
> (and a request from E Shattow).
> 

-- 
Yixun Lan (dlan)
