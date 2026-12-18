Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61986606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 09:16:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Nli78wbb;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=flqOFWgk
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 010A5822FA;
	Fri, 18 Dec 2026 09:16:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RmZT57On_0EX; Fri, 18 Dec 2026 09:16:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F2015822E3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797585382;
	b=We3xAhjSX4mO2WQ+4yCa8iyWOLcniGpSx5ye+m7qIsAOsolVodfjLWzb/GcCJEtE4YSi
	 f2gL/TMohZcOlwkBh5ga1+wKjLonM3xnKkNYalZRqXuLz+Gbh4sDs/1Uj24cOlheAMpqX
	 rE037Kk6W3YE7CcoSLr8DWCeyGDRy74rO1EX/lQarc1WX1NcSmSDoa0h8FmKHZibKw2DR
	 HVwdFNrzxuSUhwbfpvlU95j7aFIWNntCAhtpA9+co2QgXuaC+6lOq7xwMnQPcZd38a2/Z
	 3n48aXIt1w4vPZx8PQUbO0sWQ/YzNgBEJDMfYu7vPym10WMxyyM0yHEAjzFs7QPu3sA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797585382;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=kiaJXjogq5ezwROZ0t/avY937wkh3qNvNiR8KV78U0I=;
	b=QgyRUEZIYWHmSLYBgdA9nJhdDPvO42S21l0qVU+6t0KS67a0IgmZWyDANk613NrNIogp
	 0HYpgEpETAbvg7gFwi1L+Xz+EIJAn4urrvZAriKFwJEjITGlBmjquzHqswhBmLUX6nA7f
	 W7ew/s67AIbJYeZG20sWFJAXDxcKVxXF3FNawl84lANrS3Aivpq79z1RUZCaEV4Mrbmm1
	 Y9CvtsagwWN9vRwOJu0UGNoLCxr5BgQaXZrN9VSj5h/cJit1IdZy+JUgpmvEuTWNob64x
	 73Qaei5TFj7+t9xea/yC2k9YV39iYIA8xFpTljSLprqmDUaHWvx2q2WlReiNHGOdVfg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797585382;
	bh=kiaJXjogq5ezwROZ0t/avY937wkh3qNvNiR8KV78U0I=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Nli78wbbflqBJ6yscXS+Qw03vmK6Ad4jlVWEznVAxDkl3fkM61MzrR5hqZ5qF1GMl
	 4OcmpE2PO1TLyGOyJ5pzt2hj11O5Xxh1lTTdSq+t/ic1gV6L7Wxo8ulzDeQCazdkOO
	 1huc1/9zltShrB+vhaJIk6M0s/X6ldvuoMii8slrTEM39ctjn+078To+qhKpxXUL1i
	 IF0dKd3Q06599/s5a0W1CN6NhyshD8tn4i9P4YOEMDnDdX3eXnPmBf9uGJtLm6dZ4z
	 vDd+dGh065lE4Ox4Z5B0gptH7vWH43Pqpggbze+Wm5mz9sJKE4H4pzBB2eBnQlLyB1
	 1C5BmZvAexsjQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F2015822E3;
	Fri, 18 Dec 2026 09:16:21 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A3C821BF
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:16:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 899EA40286
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:16:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uwAeYhOf2v49 for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 09:16:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6E9FA4008F
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=185.246.84.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=flqOFWgk
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6E9FA4008F
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:16:17 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 4B8C31A1B1A;
 Fri, 18 Dec 2026 09:16:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 14B466054E;
 Fri, 18 Dec 2026 09:16:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id E8E69103C0FA5; Fri, 18 Dec 2026 10:16:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797585374; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=kiaJXjogq5ezwROZ0t/avY937wkh3qNvNiR8KV78U0I=;
 b=flqOFWgkAqYk5N6JbGx4xLiiU37OZK7/YTaTJfmNqnDQYKjwldy85yEhw9GgVYwHxL0PJ3
 nn1UcFsAJBfkHI2mDpgqL0JAjidkocwDWPhDCiCFaGPmFqwxucd3yLZuBTML3IChvZvMQi
 V58qm+c+xOwmE0lhXDIw0jttuo3SLrC8NKra5DZGvmv3Zo3agpSotvWxHFi98BuBWL+IDq
 4wQEeTUnYE8NaevarSdZ9UX+i6FgFwUhB4WXKTbd2Q5Tp3EBj7mjqvZaNB4h04VfDr9Ah1
 TX+IgbI8DR2CS4LeSMMxdnfUEf7XCKqiWWgp4tO7NPZY+DZJyouvKXnNC3YmKQ==
Message-ID: <0e51def4-5e8c-475d-ad99-a8a42ad6db5e@bootlin.com>
Date: Fri, 18 Dec 2026 10:16:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/4] net: pcs: Add PCS uclass, DW XPCS driver and MP201
 glue
To: Akash Nair <akashn@marvell.com>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Jerome Forissier
 <jerome.forissier@arm.com>, Ratheesh Kannoth <rkannoth@marvell.com>,
 Abishake Sivasanmugam <asivasanmuga@marvell.com>,
 Naveen Mamindlapalli <naveenm@marvell.com>,
 Peter Robinson <pbrobinson@gmail.com>, Marek Vasut
 <marek.vasut@mailbox.org>, Alice Guo <alice.guo@oss.nxp.com>,
 Simon Glass <sjg@chromium.org>
References: <20261215-pcs_mac_glue-v2-0-45e91f62aafc@marvell.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261215-pcs_mac_glue-v2-0-45e91f62aafc@marvell.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/15/26 06:45, Akash Nair wrote:
> This series adds a PCS (Physical Coding Sublayer) uclass, a driver for
> the Synopsys DesignWare Ethernet PCS (DW XPCS) that implements it, and
> the first user: the glue for the Synopsys DWC XGMAC as integrated in the
> Ethernet subsystem of the Marvell MP201.
> 
> It combines "net: pcs: Add generic PCS interface and Synopsys DW XPCS
> driver" and "net: dwc_eth_xgmac: add Marvell MP201 glue", which were
> previously posted as two separate RFC series, so that the interface is
> reviewed together with its user (Peter).
> 
> Motivation: why a PCS uclass
> ----------------------------
> On SoCs with a DW XPCS between the MAC and the SerDes, the MAC driver
> must configure the PCS and read back its link and auto-negotiation state
> in order to bring up Ethernet links.
> 
>   Today: every MAC driver carries its own XPCS code
> 
>     fsl_enetc_xpcs_phy.c    --> XPCS registers
>     dwc_eth_qos_intel.c     --> XPCS registers
>     sja1105.c               --> XPCS registers
>     designware.c (NPCM8xx)  --> XPCS registers
> 
>   With this series: MAC drivers share one interface
> 
>     MP201 MAC glue -----+
>     other MAC drivers --+--> PCS uclass --> DW XPCS driver
>     (may follow later)
> 
> Patches in this series
> ----------------------
>   1/4 net: pcs: Add PCS uclass and generic interface
>       Adds UCLASS_PCS, include/pcs.h, documentation, a sandbox PCS
>       driver and dm tests for the uclass.
> 
>   2/4 net: pcs: Add Synopsys DesignWare XPCS driver
> 
>   3/4 net: dwc_eth_xgmac: Add the MP201 compatible
>       Adds the MP201 compatible to xgmac_ids[]. The SoCFPGA compatible
>       is now listed only when the SoCFPGA glue is built, so that the
>       driver links with either glue alone.
> 
>   4/4 net: dwc_eth_xgmac: Add Marvell MP201 glue
>       Adds dwc_eth_xgmac_mp201.c, which hooks into struct xgmac_ops,
>       and mp201-smc.c, which controls the SerDes through SMC calls.
> 
> Architecture
> ------------
> Layering, with the patch that introduces each component:
> 
>   +------------------------------------------------------+
>   | Network core, Ethernet uclass (UCLASS_ETH)           |
>   +------------------------------------------------------+
>                             |
>                             v
>   +------------------------------------------------------+
>   | dwc_eth_xgmac + MP201 glue               (patch 3-4) |
>   +------------------------------------------------------+
>                             |  include/pcs.h
>                             v
>   +------------------------------------------------------+
>   | PCS uclass (UCLASS_PCS)                    (patch 1) |
>   +------------------------------------------------------+
>                 |                             |
>                 v                             v
>   +-----------------------------+  +------------------------+
>   | DW XPCS driver    (patch 2) |  | sandbox PCS driver     |
>   | "snps,dw-xpcs" binding      |  | for dm tests (patch 1) |
>   +-----------------------------+  +------------------------+
> 
> MP201 hardware and link
> -----------------------
> Each Ethernet port has an XGMAC connected on-chip to a Synopsys XPCS and
> to a SerDes lane (COMPHY). There is no MDIO bus for the link.
> 
>                  +----------------------------------------+
>                  |                MP201 SoC               |
>                  |  +-------+   +-------+   +----------+  |
>                  |  | XGMAC |-->| XPCS  |-->| COMPHY   |--+--> SFP / PHY
>   U-Boot         |  | (MAC) |   | (PCS) |   | (SerDes) |  |
>   dwc_eth_xgmac  |  +-------+   +-------+   +----------+  |
>   + MP201 glue   |      ^           ^             ^       |
>                  |  +---+-----------+---+         |       |
>                  |  | RF register file  |         |       |
>                  |  | (clk mode,        |         |       |
>                  |  |  PHY_RDY, status) |         |       |
>                  |  +-------------------+         |       |
>                  +--------------------------------+-------+
>                                                   |
>                          SMC (SiP service)        |
>   U-Boot -----------------------------------------> TF-A (EL3)
>                          rerate / get status       owns the COMPHY
> 
> Interface
> ---------
> struct pcs_ops provides set_config(), get_state() and disable(), each
> with a wrapper in include/pcs.h.
> 
>   - struct pcs_config selects the interface mode (iface) and the
>     negotiation mode (neg_mode: none, in-band or out-of-band).
>   - struct pcs_state reports the link, the auto-negotiation status and
>     the speed.
> 
> The semantics are documented in doc/develop/driver-model/pcs.rst.
> 
> MP201 glue
> ----------
> The glue uses two ops tables:
> 
>   - mp201_comphy_ops is a plain function-pointer table returned by
>     mp201_comphy_get_ops(). It is not a driver model device.
>   - The XPCS is reached only through the PCS uclass.
> 
> The figure below shows the steps in the order they run: step (1) at probe,
> steps (2) to (4b) when the interface is started, in mp201_link_up():
> 
>   +----------------------------------------------------------------------+
>   | MP201 MAC glue (patch 4)                                             |
>   |  at probe: xgmac_probe_resources_mp201()                         (1) |
>   |  at start: xgmac_start_resets_mp201() --> mp201_link_up()   (2)-(4b) |
>   +----------------------------------------------------------------------+
>     ||                                    ||
>     || (1) rerate()                       || (2) pcs_set_config()
>     || (4a) get_status() (ERR)            || (3) pcs_get_state()
>     ||                                    || (4b) pcs_disable() (ERR)
>     vv                                    vv
>   +--------------------------------+    +--------------------------------+
>   | struct mp201_comphy_ops        |    | struct pcs_ops   (patch 1)     |
>   |  .rerate                       |    |  .set_config                   |
>   |  .get_status                   |    |  .get_state                    |
>   | (plain struct, no priv data)   |    |  .disable                      |
>   +--------------------------------+    +--------------------------------+
>                   ^                                     ^
>                   : mp201_comphy_get_ops()              : .ops = &xpcs_ops
>   +--------------------------------+    +--------------------------------+
>   | mp201_comphy_smc_ops (patch 4) |    | snps_dw_xpcs driver  (patch 2) |
>   | SMC calls to TF-A (EL3)        |    | priv: struct dw_xpcs           |
>   +--------------------------------+    +--------------------------------+
> 
> Supported modes
> ---------------
>   iface                          neg_mode        AN         Mbps
>   PHY_INTERFACE_MODE_1000BASEKX  PCS_NEG_INBAND  Clause 37  1000
>   PHY_INTERFACE_MODE_10GBASER    PCS_NEG_NONE    none       10000
>   PHY_INTERFACE_MODE_10GKR       PCS_NEG_INBAND  Clause 73  10000
> 
> Any other iface is rejected with -EINVAL. A wrong neg_mode for a
> supported iface is rejected with -EOPNOTSUPP. A rejected request leaves
> the PCS unchanged.
> 
> Device tree
> -----------
>   ethernet@N {
>           compatible = "marvell,mp201-dwxgmac";
>           phy-mode = "10gbase-r";           /* mode table in the glue */
>           pcs-handle = <&xpcsN>;            /* PCS uclass device */
>           marvell,eth-ss-rf = <&eth_ss_rf>; /* shared register file */
>           marvell,comphy-lane = <L>;        /* SerDes lane */
>           marvell,comphy-rerate;            /* optional: set the rate
>                                                through the firmware */
>           fixed-link {
>                   speed = <10000>;
>                   full-duplex;
>           };
>   };
> 
> The link is always described by a fixed-link node, including on boards
> where a PHY sits behind the SerDes, because the XGMAC has no MDIO bus
> here. The XPCS uses the existing "snps,dw-xpcs" binding.
> 
> Other users of the Synopsys XPCS in the tree
> --------------------------------------------
> The same IP is already programmed by hand in:
> 
>   drivers/net/fsl_enetc_xpcs_phy.c   NXP ENETC, over MDIO
>   drivers/net/dwc_eth_qos_intel.c    Intel mGBE, over MDIO
>   drivers/net/sja1105.c              NXP SJA1105/SJA1110, over SPI
>   drivers/net/designware.c           NPCM8xx only, MMIO (indirect page)
> 
> These drivers are not converted by this series. The Airoha PCS driver is
> not converted either, as I have no Airoha hardware to validate it.
> 
> Testing
> -------
> Done:
>   - checkpatch.pl: no errors. Warnings:
>       * MAINTAINERS: new files, and this series adds no entry.
>       * "#if IS_ENABLED()" around the xgmac_ids[] entries in patch 3;
>         this cannot be an if() inside a static initializer.
>   - buildman, every commit of the series, for sandbox, qemu_arm64 and
>     all socfpga_agilex5 boards: no new warnings or errors, and no size
>     change on qemu_arm64 and socfpga_agilex5.
>   - MP201 glue built on qemu_arm64 with CONFIG_DWC_ETH_XGMAC_MP201=y.
>   - Sandbox: "ut dm pcs_*" runs the 5 PCS uclass tests, 0 failures.
>   - Synopsys VDK model: probe; pcs_set_config() for the three modes;
>     pcs_get_state(); pcs_disable(); and the glue register writes in the
>     intended order, with read-back of the written values.
> 
> Not tested:
>   - Packet I/O: the VDK model has no real link partner or data path.
>   - Real hardware, including real SerDes bring-up and a real PCS link.
> 
> Not implemented in this series
> ------------------------------
>   - Further interface modes: 10G SFP+ (copper with auto-negotiation, and
>     optical SR/LR/DR/ER), 2.5GBASE-KX, 2.5GBASE-X, 1000BASE-CR, USXGMII,
>     HS-SGMII and SGMII.
>   - Clause 73 Next Pages.
>   - MDIO access and the "direct" register mapping.
>   - External PHY handling, i.e. configuring the PCS and an external PHY
>     together.
>   - MAC speed programming above 1 Gbps (2.5, 5 and 10 Gbps) in the core
>     driver, drivers/net/dwc_eth_xgmac.c. See the question below.
> 
> Question for reviewers
> ----------------------
> The core driver, drivers/net/dwc_eth_xgmac.c, programs the MAC speed
> only for 10, 100 and 1000 Mbps. xgmac_adjust_link() rejects any other
> speed with -EINVAL, and the speed-select values for 2.5, 5 and 10 Gbps
> in dwc_eth_xgmac.h are defined but not used. The MP201 glue describes
> the link as a fixed-link at the speed of the PCS mode, so the 10 Gbps
> modes (10GBASE-R and 10GBASE-KR) need this support in the core driver.
> This series does not add it.
> 
> Would you prefer that I add the 2.5, 5 and 10 Gbps support to the core
> driver in a follow-up series, or include it in this one? I would also
> welcome any preference on the approach, for example extending
> xgmac_adjust_link() directly or adding a hook to struct xgmac_ops.

I'd say, start small :) between the PCS layer, XPCS driver and the XGMAC
glue, it's already quite a lot. you can then iterate and add the >1G speeds :)

Maxime

> 
> Changes in v2
> -------------
>   - Combine the PCS RFC v2 and the MP201 glue RFC v1 into one series.
>   - Drop the RFC tag.
>   - Rebase on next.
>   - Patch 2: drop the sentence saying the driver has no in-tree user yet.
>   - State the origin of the code the same way in the cover letter,
>     patch 2 and the documentation.
> 
> Previous versions:
>   - PCS RFC v1:
>     https://lore.kernel.org/u-boot/20261028100259.2491887-1-akashn@marvell.com/
>   - PCS RFC v2:
>     https://patch.msgid.link/20261201-rfc-net-pcs-driver-v2-0-dba7cb0bf4a3@marvell.com
>   - Glue RFC v1:
>     https://patch.msgid.link/20261202-rfc-mp201-mac-v1-0-7a6be718f52d@marvell.com
> 
> Signed-off-by: Akash Nair <akashn@marvell.com>
> ---
> Akash Nair (4):
>       net: pcs: Add PCS uclass and generic interface
>       net: pcs: Add Synopsys DesignWare XPCS driver
>       net: dwc_eth_xgmac: Add the MP201 compatible
>       net: dwc_eth_xgmac: Add Marvell MP201 glue
> 
>  arch/sandbox/dts/test.dts             |   8 +
>  configs/sandbox_defconfig             |   3 +
>  doc/api/index.rst                     |   1 +
>  doc/api/pcs.rst                       |  11 +
>  doc/develop/driver-model/index.rst    |   2 +
>  doc/develop/driver-model/pcs-xpcs.rst | 195 ++++++++
>  doc/develop/driver-model/pcs.rst      | 225 +++++++++
>  drivers/net/Kconfig                   |  18 +
>  drivers/net/Makefile                  |   3 +
>  drivers/net/dwc_eth_xgmac.c           |   8 +
>  drivers/net/dwc_eth_xgmac.h           |   1 +
>  drivers/net/dwc_eth_xgmac_mp201.c     | 576 ++++++++++++++++++++++
>  drivers/net/dwc_eth_xgmac_mp201.h     |  39 ++
>  drivers/net/mp201-smc.c               | 106 ++++
>  drivers/net/pcs/Kconfig               |  34 ++
>  drivers/net/pcs/Makefile              |   8 +
>  drivers/net/pcs/pcs-sandbox.c         |  91 ++++
>  drivers/net/pcs/pcs-uclass.c          |  53 ++
>  drivers/net/pcs/pcs-xpcs.c            | 878 ++++++++++++++++++++++++++++++++++
>  include/dm/uclass-id.h                |   1 +
>  include/pcs.h                         | 137 ++++++
>  test/dm/Makefile                      |   1 +
>  test/dm/pcs.c                         | 133 +++++
>  23 files changed, 2532 insertions(+)
> ---
> base-commit: 673981ba9307e7b48ff1ee7882535c1cc86cf49a
> change-id: 20261211-pcs_mac_glue-6ddb150049dc
> 
> Best regards,
> --  
> Akash Nair <akashn@marvell.com>

