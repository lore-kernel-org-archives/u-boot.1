Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B20E606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 05:45:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jaH+2JL6;
	dkim=pass (2048-bit key, unprotected) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=PzSDdXPj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D1BB6405C6;
	Tue, 15 Dec 2026 05:45:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7CEG5OEXmZRG; Tue, 15 Dec 2026 05:45:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8F9D040623
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797313526;
	b=SJYvAURh1cLu/HLsaW3UOUFJUU/mrcqo2YWZHsgsOPvewGrX9t4yZ2a2YTRe5Oo32Mi/
	 98gQ7EbcIsxKk/mmdFRLUPlR9pnFZ3EP0UtyhPWc1RMMw8rmnLxR8m6sKImqb2dSdncf5
	 9aOvSVVlCLEZxQORW43xPjyIyrrBMS5/sApsMB8OjfpoARddApMi+opWPrfh2T5u4Sidy
	 dloKinTXd3IWwTcCtCu1RIONe1Uh9AAGjHttX+6GEPB5EhKcNPJ83ewSBKA9MRaUSWAZt
	 M2kBA6Wv3yZWiPkYeM5Imi+cSWV9sPp/DDyAH0T/FqecQHljo6IO/GA+qnn1dFercZA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797313526;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:Received:Received:From:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=TTUjID1rMl87ZrDP57ppwJ0Lluq7uwrKoDoaTtoQ1FY=;
	b=CDssaIoq+OiV1IHxr5GfZr7iMDgRJH0q5iw7xF+IY6Fl8BgxM2VpoiXgxjzrH41AMmuF
	 72f/gJNdDMrhnTRtM8jzQdxiNlyJVzaeZ9nvVL7MXCDpxMbBzR6FiZN5T9Qr7XIi4IQ0H
	 Zjic0b6SlDx8+Gjkgb4tRTnkjftSL3HWVzzQ5C/sz/Jf+uRH1LwSTDoeSC/7p9Ax8l2bP
	 tbfyzi4tbGxa8ol3KgUVhIMHRbJev4xb3B9WGu0LUS6n9dT/2YZhjZH96KlgiL8NW5OSB
	 W0djDkBQXeu+KcLEuHLJJ/jFuD7qDT4Xb8e85MbmHRT9WAQNE73EQI/zwOHTnWD6Wtw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797313526;
	bh=TTUjID1rMl87ZrDP57ppwJ0Lluq7uwrKoDoaTtoQ1FY=;
	h=From:Subject:Date:To:CC:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=jaH+2JL6YsCofEFkex0KSvmUsY8/5qf70fwDyiGiK5T1u1IqgQrO1gsXpQpuAHbMW
	 bd0EC96jU1Lv+61Q/N025PCEh45OFnnrEbiLiIfxJsacwJKYm3PVuMlG9sbyMbikB+
	 LhKzpLk0XiAcdbU+pDKzOuBMaH6Cb9dNTBl+ikuHSXC6VuYWu9Zc2IagdK2JqKAwZP
	 +M9YffXPtQcC75abjlCynVEESV56ve8T9b3AC/L5SzMQ0bzRKFnA0tTP+6Z2qmQ/Re
	 azHlk0i5FQI0B6xOInC/ET89+nULK1OUM+MDQus4pTqGW+d89mqwhGVz8kZYw3Dq5t
	 sKUCvi0LqCpqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8F9D040623;
	Tue, 15 Dec 2026 05:45:26 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C453325C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 05:45:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BF18C606D0
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 05:45:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vde7CY6lHPoz for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 05:45:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2A88760685
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=67.231.156.173
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=67.231.156.173;
 helo=mx0b-0016f401.pphosted.com;
 envelope-from=prvs=3809abfed6=akashn@marvell.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=marvell.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256
 header.s=pfpt0220 header.b=PzSDdXPj
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com
 [67.231.156.173])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2A88760685
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 05:45:23 +0000 (UTC)
Received: from pps.filterd (m0431383.ppops.net [127.0.0.1])
 by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF3Ick6243001; Mon, 14 Dec 2026 21:45:16 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=pfpt0220; bh=TTUjID1rMl87ZrDP57ppwJ0
 Lluq7uwrKoDoaTtoQ1FY=; b=PzSDdXPjfnGAA3zL087ECn1rSa5xmiz9X1YCBH8
 IT9pEw5Pt/4S+HSDUqrx4/fR37Al+TU9b2/yzx1sow6pmDDt4JqTdZ9tFBJhdWS5
 s0v6ccUtjBKGhKJtsmp/x8anHlFpPhSnYKtutz7nHmQ1OdvYnHnZua93k96UCtvi
 r8Am3Cuz6hNuSISHWiUHA+xhIa7Sb4ULgyIeovJ2m4H9IuOV4T5meGnAZOWrpQGm
 u1a3SEYUhlQRZXlZHeRvw6El1yfAXdAa0Ru6poehlAvNyOl5CrAhSPNe91NaCO8G
 +GbgOvJuc+g08YB1TP1X27VIGEQga4OsJMeJTt7S6acAApQ==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
 by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jjd8ecyem-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 14 Dec 2026 21:45:16 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Mon, 14 Dec 2026 21:45:15 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Mon, 14 Dec 2026 21:45:15 -0800
Received: from [127.0.1.1] (unknown [10.29.36.146])
 by maili.marvell.com (Postfix) with ESMTP id 6786F3F709A;
 Mon, 14 Dec 2026 21:45:11 -0800 (PST)
From: Akash Nair <akashn@marvell.com>
Subject: [PATCH v2 0/4] net: pcs: Add PCS uclass, DW XPCS driver and MP201 glue
Date: Tue, 15 Dec 2026 05:45:08 +0000
Message-ID: <20261215-pcs_mac_glue-v2-0-45e91f62aafc@marvell.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAOTTIGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyjHQUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ND3YLk4vjcxOT49JzSVF2zlJQkQ1MDAxPLlGQloJaCotS0zAqwcdG
 xEH5xaVJWanIJyAyl2loAvzi/GnAAAAA=
X-Change-ID: 20261211-pcs_mac_glue-6ddb150049dc
To: <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>, Jerome Forissier <jerome.forissier@arm.com>,
 Akash Nair <akashn@marvell.com>, Ratheesh Kannoth <rkannoth@marvell.com>,
 Abishake Sivasanmugam <asivasanmuga@marvell.com>,
 Naveen Mamindlapalli <naveenm@marvell.com>, Peter Robinson
 <pbrobinson@gmail.com>, Marek Vasut <marek.vasut@mailbox.org>, Alice Guo
 <alice.guo@oss.nxp.com>, Simon Glass <sjg@chromium.org>, Maxime Chevallier
 <maxime.chevallier@bootlin.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: eeUhcDUfR_g6CE1imgIYZJVm28wUmZ9-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyMiBTYWx0ZWRfX3Jfc/vryUjxx
 Of1YU0sguHVdgQC7CZQiowQBBHWut4qrgl2g4yyqg2Vcu8Bl4Qlu3ywq1RD4EvczCriSQYGvHiu
 lNj2B7/1tv049FHkaqReHZGn1FS9LCVPGhqDFLLZ5pY354MqmWB83hgLhKYR6ejUI2WMtp1myLG
 5wndaBWopot5LZwegb6mOsXUgjDqtRHhbJlJNUF++z37rKl1BC78xfh5xTCqhgs02qHKyeU6dCc
 jFY36aRQgwWf27YKQop+HicBLj9pMO5C/QxY7twVLlpbNqAFn+tmBznqM57TGbuzvMT7LFZiRTH
 t8eInmPMyIhHkodhczdJQY+WQwo7ZOPMPAieX+O/B4ZTvjp0NrlfmBX+UBSA05Y2e9L2BRfhqAu
 XW6rBybCxbldzR3gcCUoWOCOJz963PUaYAjWTBGkM4n/IRgIF0qR2RktTj7E9bEY4u76ACttzpn
 naqY/gMtMTeMzMtoDsg==
X-Proofpoint-ORIG-GUID: eeUhcDUfR_g6CE1imgIYZJVm28wUmZ9-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyMiBTYWx0ZWRfX7lV4q2uAOq3e
 LU0jmGIw6YNbHMwkVW3cT2aePJ7AX5pV/bLkuQ1L23l1GF87PMKa7C4qZzVmk4vO5Hw3O72DZQ1
 Mo5qBtMB+tCWbycWk8XfScGYIUC+1lI=
X-Authority-Analysis: v=2.4 cv=EMWTQFZC c=1 sm=1 tr=0 ts=6b20d3ec cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=l0iWHRpgs5sLHlkKQ1IR:22 a=qit2iCtTFQkLgVSMPQTB:22 a=VwQbUJbxAAAA:8
 a=M5GUcnROAAAA:8 a=bC-a23v3AAAA:8 a=qyXSoeq1Es9Ta53FztEA:9 a=QEXdDO2ut3YA:10
 a=OBjm3rFKGHvpk9ecZwUJ:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds a PCS (Physical Coding Sublayer) uclass, a driver for
the Synopsys DesignWare Ethernet PCS (DW XPCS) that implements it, and
the first user: the glue for the Synopsys DWC XGMAC as integrated in the
Ethernet subsystem of the Marvell MP201.

It combines "net: pcs: Add generic PCS interface and Synopsys DW XPCS
driver" and "net: dwc_eth_xgmac: add Marvell MP201 glue", which were
previously posted as two separate RFC series, so that the interface is
reviewed together with its user (Peter).

Motivation: why a PCS uclass
----------------------------
On SoCs with a DW XPCS between the MAC and the SerDes, the MAC driver
must configure the PCS and read back its link and auto-negotiation state
in order to bring up Ethernet links.

  Today: every MAC driver carries its own XPCS code

    fsl_enetc_xpcs_phy.c    --> XPCS registers
    dwc_eth_qos_intel.c     --> XPCS registers
    sja1105.c               --> XPCS registers
    designware.c (NPCM8xx)  --> XPCS registers

  With this series: MAC drivers share one interface

    MP201 MAC glue -----+
    other MAC drivers --+--> PCS uclass --> DW XPCS driver
    (may follow later)

Patches in this series
----------------------
  1/4 net: pcs: Add PCS uclass and generic interface
      Adds UCLASS_PCS, include/pcs.h, documentation, a sandbox PCS
      driver and dm tests for the uclass.

  2/4 net: pcs: Add Synopsys DesignWare XPCS driver

  3/4 net: dwc_eth_xgmac: Add the MP201 compatible
      Adds the MP201 compatible to xgmac_ids[]. The SoCFPGA compatible
      is now listed only when the SoCFPGA glue is built, so that the
      driver links with either glue alone.

  4/4 net: dwc_eth_xgmac: Add Marvell MP201 glue
      Adds dwc_eth_xgmac_mp201.c, which hooks into struct xgmac_ops,
      and mp201-smc.c, which controls the SerDes through SMC calls.

Architecture
------------
Layering, with the patch that introduces each component:

  +------------------------------------------------------+
  | Network core, Ethernet uclass (UCLASS_ETH)           |
  +------------------------------------------------------+
                            |
                            v
  +------------------------------------------------------+
  | dwc_eth_xgmac + MP201 glue               (patch 3-4) |
  +------------------------------------------------------+
                            |  include/pcs.h
                            v
  +------------------------------------------------------+
  | PCS uclass (UCLASS_PCS)                    (patch 1) |
  +------------------------------------------------------+
                |                             |
                v                             v
  +-----------------------------+  +------------------------+
  | DW XPCS driver    (patch 2) |  | sandbox PCS driver     |
  | "snps,dw-xpcs" binding      |  | for dm tests (patch 1) |
  +-----------------------------+  +------------------------+

MP201 hardware and link
-----------------------
Each Ethernet port has an XGMAC connected on-chip to a Synopsys XPCS and
to a SerDes lane (COMPHY). There is no MDIO bus for the link.

                 +----------------------------------------+
                 |                MP201 SoC               |
                 |  +-------+   +-------+   +----------+  |
                 |  | XGMAC |-->| XPCS  |-->| COMPHY   |--+--> SFP / PHY
  U-Boot         |  | (MAC) |   | (PCS) |   | (SerDes) |  |
  dwc_eth_xgmac  |  +-------+   +-------+   +----------+  |
  + MP201 glue   |      ^           ^             ^       |
                 |  +---+-----------+---+         |       |
                 |  | RF register file  |         |       |
                 |  | (clk mode,        |         |       |
                 |  |  PHY_RDY, status) |         |       |
                 |  +-------------------+         |       |
                 +--------------------------------+-------+
                                                  |
                         SMC (SiP service)        |
  U-Boot -----------------------------------------> TF-A (EL3)
                         rerate / get status       owns the COMPHY

Interface
---------
struct pcs_ops provides set_config(), get_state() and disable(), each
with a wrapper in include/pcs.h.

  - struct pcs_config selects the interface mode (iface) and the
    negotiation mode (neg_mode: none, in-band or out-of-band).
  - struct pcs_state reports the link, the auto-negotiation status and
    the speed.

The semantics are documented in doc/develop/driver-model/pcs.rst.

MP201 glue
----------
The glue uses two ops tables:

  - mp201_comphy_ops is a plain function-pointer table returned by
    mp201_comphy_get_ops(). It is not a driver model device.
  - The XPCS is reached only through the PCS uclass.

The figure below shows the steps in the order they run: step (1) at probe,
steps (2) to (4b) when the interface is started, in mp201_link_up():

  +----------------------------------------------------------------------+
  | MP201 MAC glue (patch 4)                                             |
  |  at probe: xgmac_probe_resources_mp201()                         (1) |
  |  at start: xgmac_start_resets_mp201() --> mp201_link_up()   (2)-(4b) |
  +----------------------------------------------------------------------+
    ||                                    ||
    || (1) rerate()                       || (2) pcs_set_config()
    || (4a) get_status() (ERR)            || (3) pcs_get_state()
    ||                                    || (4b) pcs_disable() (ERR)
    vv                                    vv
  +--------------------------------+    +--------------------------------+
  | struct mp201_comphy_ops        |    | struct pcs_ops   (patch 1)     |
  |  .rerate                       |    |  .set_config                   |
  |  .get_status                   |    |  .get_state                    |
  | (plain struct, no priv data)   |    |  .disable                      |
  +--------------------------------+    +--------------------------------+
                  ^                                     ^
                  : mp201_comphy_get_ops()              : .ops = &xpcs_ops
  +--------------------------------+    +--------------------------------+
  | mp201_comphy_smc_ops (patch 4) |    | snps_dw_xpcs driver  (patch 2) |
  | SMC calls to TF-A (EL3)        |    | priv: struct dw_xpcs           |
  +--------------------------------+    +--------------------------------+

Supported modes
---------------
  iface                          neg_mode        AN         Mbps
  PHY_INTERFACE_MODE_1000BASEKX  PCS_NEG_INBAND  Clause 37  1000
  PHY_INTERFACE_MODE_10GBASER    PCS_NEG_NONE    none       10000
  PHY_INTERFACE_MODE_10GKR       PCS_NEG_INBAND  Clause 73  10000

Any other iface is rejected with -EINVAL. A wrong neg_mode for a
supported iface is rejected with -EOPNOTSUPP. A rejected request leaves
the PCS unchanged.

Device tree
-----------
  ethernet@N {
          compatible = "marvell,mp201-dwxgmac";
          phy-mode = "10gbase-r";           /* mode table in the glue */
          pcs-handle = <&xpcsN>;            /* PCS uclass device */
          marvell,eth-ss-rf = <&eth_ss_rf>; /* shared register file */
          marvell,comphy-lane = <L>;        /* SerDes lane */
          marvell,comphy-rerate;            /* optional: set the rate
                                               through the firmware */
          fixed-link {
                  speed = <10000>;
                  full-duplex;
          };
  };

The link is always described by a fixed-link node, including on boards
where a PHY sits behind the SerDes, because the XGMAC has no MDIO bus
here. The XPCS uses the existing "snps,dw-xpcs" binding.

Other users of the Synopsys XPCS in the tree
--------------------------------------------
The same IP is already programmed by hand in:

  drivers/net/fsl_enetc_xpcs_phy.c   NXP ENETC, over MDIO
  drivers/net/dwc_eth_qos_intel.c    Intel mGBE, over MDIO
  drivers/net/sja1105.c              NXP SJA1105/SJA1110, over SPI
  drivers/net/designware.c           NPCM8xx only, MMIO (indirect page)

These drivers are not converted by this series. The Airoha PCS driver is
not converted either, as I have no Airoha hardware to validate it.

Testing
-------
Done:
  - checkpatch.pl: no errors. Warnings:
      * MAINTAINERS: new files, and this series adds no entry.
      * "#if IS_ENABLED()" around the xgmac_ids[] entries in patch 3;
        this cannot be an if() inside a static initializer.
  - buildman, every commit of the series, for sandbox, qemu_arm64 and
    all socfpga_agilex5 boards: no new warnings or errors, and no size
    change on qemu_arm64 and socfpga_agilex5.
  - MP201 glue built on qemu_arm64 with CONFIG_DWC_ETH_XGMAC_MP201=y.
  - Sandbox: "ut dm pcs_*" runs the 5 PCS uclass tests, 0 failures.
  - Synopsys VDK model: probe; pcs_set_config() for the three modes;
    pcs_get_state(); pcs_disable(); and the glue register writes in the
    intended order, with read-back of the written values.

Not tested:
  - Packet I/O: the VDK model has no real link partner or data path.
  - Real hardware, including real SerDes bring-up and a real PCS link.

Not implemented in this series
------------------------------
  - Further interface modes: 10G SFP+ (copper with auto-negotiation, and
    optical SR/LR/DR/ER), 2.5GBASE-KX, 2.5GBASE-X, 1000BASE-CR, USXGMII,
    HS-SGMII and SGMII.
  - Clause 73 Next Pages.
  - MDIO access and the "direct" register mapping.
  - External PHY handling, i.e. configuring the PCS and an external PHY
    together.
  - MAC speed programming above 1 Gbps (2.5, 5 and 10 Gbps) in the core
    driver, drivers/net/dwc_eth_xgmac.c. See the question below.

Question for reviewers
----------------------
The core driver, drivers/net/dwc_eth_xgmac.c, programs the MAC speed
only for 10, 100 and 1000 Mbps. xgmac_adjust_link() rejects any other
speed with -EINVAL, and the speed-select values for 2.5, 5 and 10 Gbps
in dwc_eth_xgmac.h are defined but not used. The MP201 glue describes
the link as a fixed-link at the speed of the PCS mode, so the 10 Gbps
modes (10GBASE-R and 10GBASE-KR) need this support in the core driver.
This series does not add it.

Would you prefer that I add the 2.5, 5 and 10 Gbps support to the core
driver in a follow-up series, or include it in this one? I would also
welcome any preference on the approach, for example extending
xgmac_adjust_link() directly or adding a hook to struct xgmac_ops.

Changes in v2
-------------
  - Combine the PCS RFC v2 and the MP201 glue RFC v1 into one series.
  - Drop the RFC tag.
  - Rebase on next.
  - Patch 2: drop the sentence saying the driver has no in-tree user yet.
  - State the origin of the code the same way in the cover letter,
    patch 2 and the documentation.

Previous versions:
  - PCS RFC v1:
    https://lore.kernel.org/u-boot/20261028100259.2491887-1-akashn@marvell.com/
  - PCS RFC v2:
    https://patch.msgid.link/20261201-rfc-net-pcs-driver-v2-0-dba7cb0bf4a3@marvell.com
  - Glue RFC v1:
    https://patch.msgid.link/20261202-rfc-mp201-mac-v1-0-7a6be718f52d@marvell.com

Signed-off-by: Akash Nair <akashn@marvell.com>
---
Akash Nair (4):
      net: pcs: Add PCS uclass and generic interface
      net: pcs: Add Synopsys DesignWare XPCS driver
      net: dwc_eth_xgmac: Add the MP201 compatible
      net: dwc_eth_xgmac: Add Marvell MP201 glue

 arch/sandbox/dts/test.dts             |   8 +
 configs/sandbox_defconfig             |   3 +
 doc/api/index.rst                     |   1 +
 doc/api/pcs.rst                       |  11 +
 doc/develop/driver-model/index.rst    |   2 +
 doc/develop/driver-model/pcs-xpcs.rst | 195 ++++++++
 doc/develop/driver-model/pcs.rst      | 225 +++++++++
 drivers/net/Kconfig                   |  18 +
 drivers/net/Makefile                  |   3 +
 drivers/net/dwc_eth_xgmac.c           |   8 +
 drivers/net/dwc_eth_xgmac.h           |   1 +
 drivers/net/dwc_eth_xgmac_mp201.c     | 576 ++++++++++++++++++++++
 drivers/net/dwc_eth_xgmac_mp201.h     |  39 ++
 drivers/net/mp201-smc.c               | 106 ++++
 drivers/net/pcs/Kconfig               |  34 ++
 drivers/net/pcs/Makefile              |   8 +
 drivers/net/pcs/pcs-sandbox.c         |  91 ++++
 drivers/net/pcs/pcs-uclass.c          |  53 ++
 drivers/net/pcs/pcs-xpcs.c            | 878 ++++++++++++++++++++++++++++++++++
 include/dm/uclass-id.h                |   1 +
 include/pcs.h                         | 137 ++++++
 test/dm/Makefile                      |   1 +
 test/dm/pcs.c                         | 133 +++++
 23 files changed, 2532 insertions(+)
---
base-commit: 673981ba9307e7b48ff1ee7882535c1cc86cf49a
change-id: 20261211-pcs_mac_glue-6ddb150049dc

Best regards,
--  
Akash Nair <akashn@marvell.com>

