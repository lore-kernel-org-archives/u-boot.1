Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C9FE606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 23:31:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=l001Nbuw;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=OZFrm7Am
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EAC5781E77;
	Fri, 11 Dec 2026 23:30:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3lYf7rqrzQbJ; Fri, 11 Dec 2026 23:30:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8FCDF81E72
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797031857;
	b=cQWoSZO60qwjOhu4GaW26bK9vKjhjR/dWNhfN0+OBApbgBZbBQcg4ybxqO2YtIw6kh04
	 Ktk7MBgt1Cs+52S1dezZhSRkDalaTfeXjeu8xxvbk0y9H/UIp5xnxjie/D/QE7rP/x6/x
	 slWHVStSFLbknl8tDsx3eTTVgNc1HFu4hu5jlSXy+Ko0KraeyCYaq2cjUtqn4+HzJwN4P
	 Ha4E2qPzptOqAz2PKCtQM/8eQ00BxvebAEd4uPz8m2oiGd+GZH5Bn1WHV3P36ck/idG7Y
	 Dj/hkoVZayV+CIHn8aWEkF+Zu9j8i+pM/NGmke9AOiKZ7+5j/BO51Cx0veUUYR4v8oQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797031857;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=hmZPhTkEl+YR5gHpyswfV6eK49Qq/UyQWeXzsgQovC4=;
	b=eYCJLAqJtlNYbmvtd6wokueAR4mLtWn/3s8Jns9ToEMgM5GfBQi1zJet1aB8d+3FgJqZ
	 ZUMp+nXzyEz1/B9zPrjZwyvzbYxN3Hsbd8FzsNWVx52iOxN1AeHyKmtJ/hqCWFKbGtoJe
	 1NII0hfuejVIyt73LEY9j72Foc1lCIlyuCt9M82hvnqwp++CrZa7wj9cbvLsX4WoGzQ2R
	 f2HgjCeT9Owh8gOoFTu88H1WkvW3ZV884zwZgsUtnWwqmdVQhgnaY7nuFkFiIRyLgOlKz
	 RsQBSkv7HEbxVV63T2aJalUflAfZq0pRUg2KZiZMtd9NGrVnGbOr21VjbQTYQHoeIcQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797031857;
	bh=hmZPhTkEl+YR5gHpyswfV6eK49Qq/UyQWeXzsgQovC4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=l001NbuwvBIuHXW2e9LuQijA3Yu5A7si10pX0jNUnrrSxmjJoBC1nXLnc9TLtJT2S
	 +uqu4W228FlpP4l8WotSsxLqkDU/HJoL5vs83tgvTlCZeXDwuEjW3BHsRsQMZtjheY
	 W53fFU5OGIjXe0EGfCPq1ghfFiOX5HNn8Q4L8BMulEF1Sgnx2PCKmDi5Il/uVLtR5/
	 WoAEVJZkiFhjoAYmq+ia4yYI0f1uw0b5hSQLstTfQkMm9QNu6wH51ty63mrYiA2dDc
	 BlMaoDZ94pSbI6VwayGWaZML0ucsqth72GSdyb69wETdfmgN54cXXFSAc3ovw+cWZJ
	 6YXSWrz4Dylow==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8FCDF81E72;
	Fri, 11 Dec 2026 23:30:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 914F9111
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 23:30:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 82EDB40C54
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 23:30:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NJ8XMzjfOZGC for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 23:30:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3FD54409F1
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a01:e0c:1:1599::14"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::14;
 helo=smtp5-g21.free.fr; envelope-from=vjardin@free.fr; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr
 header.a=rsa-sha256 header.s=smtp-20201208 header.b=OZFrm7Am
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [IPv6:2a01:e0c:1:1599::14])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3FD54409F1
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 23:30:54 +0000 (UTC)
Received: from L30177.local (unknown [78.242.188.111])
 (Authenticated sender: vjardin@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPSA id F2CD75FFB4;
 Sat, 12 Dec 2026 00:30:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
 s=smtp-20201208; t=1797031852;
 bh=CmJ2iK1XjtDDNR7Z2QMqpB4Vy7l6Iunw1VzByPQylbk=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=OZFrm7Amq9KgxwK1uI0cWCiul3cxMq++8xJ4GiJ77VpTR0HjMnwVHn+wp3u03C3zs
 Z7TdDtjXvrCuL0f2hEl77/orQ8IWb7P9XYguTzhKhKc6yr5M0O4Kk5LbTVdNnWnltm
 20CvFD06cIvhc42x+KiVMkmG1nErlZlKgcqqjCWDdeKA5l/sxKVu2nzCrbOGw9BN04
 z9qIeviR7LHKWhEdHWUATiLcuzyLPLr8LNjvl0L0BA+KMQ/JyxWyWzmysE9L3dMvwo
 cccWaRRmhdiJLM//mJzPhlj5hOJVzAqOwE2kr/9ssKzLXxUG8Z06YDjzYV5BVNiyc/
 2ZZkzW4jqKjAA==
Date: Sat, 12 Dec 2026 00:30:43 +0100
From: Vincent Jardin <vjardin@free.fr>
To: Vladimir Oltean <vladimir.oltean@nxp.com>
Cc: u-boot@lists.u-boot-project.org, Fabio Estevam <festevam@gmail.com>,
 Tom Rini <trini@konsulko.com>, Peng Fan <peng.fan@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>,
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>
Subject: Re: [PATCH] pinctrl: nxp: add the Layerscape RCW pad-mux driver
Message-ID: <axyHo_GgUrrCXPG4@L30177.local>
References: <20261211095706.3622640-1-vjardin@free.fr>
 <axv0MNGq94WVHEEb@lxl00025.wbi.nxp.com>
 <axxCUzi7XR0IZBj4@L30177.local>
 <axxi40UYR7hS1MTm@lxl00025.wbi.nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <axxi40UYR7hS1MTm@lxl00025.wbi.nxp.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vladimir,

> Can you give me a device tree patch that allows me to test your change,
> so we operate under the same conditions? Brain is currently out of
> service for some reason, I tried to enable the driver with the attached
> patch, it didn't work and I didn't investigate why.

Right, same than linux.

Two things are missing with your patch:
 - the driver is not built: CONFIG_PINCTRL=y is not enough, it needs
   CONFIG_PINCTRL_LAYERSCAPE_RCW=y too. I gave it no default, Linux
   has default ARCH_LAYERSCAPE. I am puzzled... to add it in a v2 ?!

 - nothing uses the node: no device has a pinctrl-0, so nothing is
   written to the override registers

The PS below goes on top of yours. It enables the driver in the same
defconfigs and gives the I2C nodes of fsl-lx2160a.dtsi their default pin
state, with the labels of the Linux dtsi.

I tested both on the Nodebox v3 built from its in-tree device
tree, fsl-lx2160a-nbxv3.dts on fsl-lx2160a.dtsi, so the same conditions
as the NXP boards. Its RCW sets XSPI1_A_DATA74 to GPIO and SDHC1 to SPI:

  => pinmux list
  | pinctrl@12c    | layerscape-rcw-pinmux    | syscon@1e00000
  => md.l 0x1e0012c 3              RCWSR12..14
  01e0012c: 1a008600 01250400 00000000
  => md.l 0x70010012c 3            RCWCR12..14, nothing probed yet
  70010012c: 00000000 00000000 00000000
  => i2c dev 0 ... i2c dev 4       the 5 enabled controllers
  => md.l 0x1e0012c 3
  01e0012c: 1a008600 01250400 00000000
  => md.l 0x70010012c 3
  70010012c: 1a008600 00000000 00000000

The first pin state writes the whole RCWSR12 value to RCWCR12, so the
other fields are kept. pinmux status decodes all the fields, and Linux
boots with the same pads afterwards.

thank you,
  Vincent

PS, for the DTSI:

+               pinctrl-names = "default";
+               pinctrl-0 = <&i2c1_pins>;
etc...

for the defconfig:

+CONFIG_PINCTRL_LAYERSCAPE_RCW=y
