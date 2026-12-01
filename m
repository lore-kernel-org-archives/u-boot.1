Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F33606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 08:46:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=N1mc1aOP;
	dkim=pass (2048-bit key, unprotected) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=B8fzYVna
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DB6DF81010;
	Tue,  1 Dec 2026 08:46:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gDFpR3uk6jD5; Tue,  1 Dec 2026 08:46:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BC80E80FFA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796114786;
	b=BFv20vCu0xz6KyAm8ilnzlE54didwG6uWangkHSjyiP9Z5oVTbFqomokhpVoAzw6z1Wu
	 Gble0T/GoG3FVBDS9oYO1vbNn6bt6h4OfovgmlwgUmwMLUptcwRAdOEcySCWUm8nTtmer
	 PZzy/CR+La/XbsdSR3mPCFSFQ9l8XdaJbaSXiPBuBnkE3/A7Zipb81aGZeXTcVwEd+Y/n
	 08+vFc5GjwyZBk/no2v3lsSjwvsbwIrCyI8T9qssiHSSwCEmaIk+Egz0vrvygzBzrUZct
	 O+aM7n0TOsPz8Hwt2jHq2oEaZtp0MnPIilt2wVuJhq0HI38QWQSEX29ymaTZ+DAzoGw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796114786;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:Received:Received:From:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=7NxGIDbYqLjRUXo1zdNwC8ZsmbmuI8BycEYOjnK30Eo=;
	b=IMy+8hHxwCj1PcZKsbjbR7abxB4gdw+MWyHjz+cyhq1FpnnJeBdtyu5Kjxh/3S0lFvlw
	 fy5OzUFb7p+yhMkIPCQUI2U3Tq5HFngF1sSwFpdO4fn5Jwz4ISmZO2iDEKt2jWR/wpVIZ
	 77nLvHbkVT33pCxaojC3QwPPkJkksLQX/m1Oju9CFA6osQ0JrIm2WqLxXp1BpRHTf7952
	 EEHcgTgf6c1G4J6xB8W1jEZcfDsBKWjj2ks6PR0Witc5/1nFoMyO3ssrIiEFYxEXZfwb9
	 7JEtM/6Izug4FcPYdhBak0WAE5MBElpWMQkNbxklw4Ctw2X3TiT9P5i5DcdwbB2aDoQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=B8fzYVna;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796114786;
	bh=7NxGIDbYqLjRUXo1zdNwC8ZsmbmuI8BycEYOjnK30Eo=;
	h=From:Subject:Date:To:CC:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=N1mc1aOPrGxUZC9lXPj87rlsVSr+d2SwYHYagObf7Yrd4BOE6HP5z+fEieU5KnRAQ
	 pgBtO4/c9mrDo4npXaNZlyxoIn95oJkmOoFFEIjoG/f9Ja7xzVTm4z9XlS7VxxKYhF
	 g9pcIH2RmGV88/kQJ3bNVHupC0NpunjLMOsY9FtNfthKfsyrrpz6E6XRmTrKx3H2fN
	 9qL/jcZ3aaG9GkJ7xPCOkjWcydyT7aEqYA0XVavAd2xVf4pf/lr1RwsV/HEvez5yQT
	 93qpKxM4G+X5nmJHvsEqCx582DXHGcmJujkVU9+VM8aLB7/7GOjoz8qUbAnZQxsaSu
	 7pnwJdIPhGJAQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BC80E80FFA;
	Tue,  1 Dec 2026 08:46:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7A47B765
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 08:46:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6BB2680FFA
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 08:46:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2erL0jHsGtmr for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 08:46:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 23A1380CE0
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=67.231.156.173
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=67.231.156.173;
 helo=mx0b-0016f401.pphosted.com;
 envelope-from=prvs=3795b2781e=akashn@marvell.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=marvell.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com
 header.a=rsa-sha256 header.s=pfpt0220 header.b=B8fzYVna
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com
 [67.231.156.173])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 23A1380CE0
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 08:46:23 +0000 (UTC)
Received: from pps.filterd (m0045851.ppops.net [127.0.0.1])
 by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B18X3Bv1915806; Tue, 1 Dec 2026 00:46:16 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=pfpt0220; bh=7NxGIDbYqLjRUXo1zdNwC8Z
 smbmuI8BycEYOjnK30Eo=; b=B8fzYVna5fTQVWui85sOfZzJ9OMCyEXUo30E95N
 HvrrAJrYL64r0aO9L1c7Af75kR6rM7GtbLM6Ao+Sgp/bo3KhwfxU71hk/Bo5YgCo
 3WvyQ1H4g59jMtzHmMjNBt7/ShSalOXeUV4rcbLPJ2ZyQJPOYv6Y3AHpLTe4jFMv
 rE+omWX35hr30yj/LwyNhNqdOx4JK9lAgYsLzfoyXmQPntslHCgS6DJnnT5FcDs8
 Kkx/R22zjLkhBlFYs3I3/cnYIzaREPW5I5u9EhdMX+6tFhWU99ZlQ58tD4cNu+Bt
 REdXHhT6EtLPBZvQ2wjPKgWRuzqTKGaP+LxxPKq2BbinXUw==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
 by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4j9tt6g1nk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 01 Dec 2026 00:46:15 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Tue, 1 Dec 2026 00:46:15 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Tue, 1 Dec 2026 00:46:15 -0800
Received: from [127.0.1.1] (unknown [10.29.36.146])
 by maili.marvell.com (Postfix) with ESMTP id 31EAE5B693F;
 Tue,  1 Dec 2026 00:46:10 -0800 (PST)
From: Akash Nair <akashn@marvell.com>
Subject: [PATCH RFC v2 0/2] net: pcs: Add generic PCS interface and
 Synopsys DW XPCS driver
Date: Tue, 1 Dec 2026 08:46:07 +0000
Message-ID: <20261201-rfc-net-pcs-driver-v2-0-dba7cb0bf4a3@marvell.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAE+JDmsC/yWMQQqDQAwAvyI5N6ALFem10Ad4LT00m6xND6skV
 gri37vV4wzMrOBiKg6XagWTRV3HXCCcKoivZx4ElQtDqEPb1KFDSxGzzDhFRzZdxJCIqaFzx5w
 SlHAySfrdp3fob1d4HNI/9JY4/3ewbT/hGXxcewAAAA==
X-Change-ID: 20261028-rfc-net-pcs-driver-bbdb1b58ddff
To: <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>, Jerome Forissier <jerome.forissier@arm.com>,
 Akash Nair <akashn@marvell.com>, Ratheesh Kannoth <rkannoth@marvell.com>,
 Abishake Sivasanmugam <asivasanmuga@marvell.com>,
 Naveen Mamindlapalli <naveenm@marvell.com>, Peter Robinson
 <pbrobinson@gmail.com>, Marek Vasut <marek.vasut@mailbox.org>, Alice Guo
 <alice.guo@oss.nxp.com>, Simon Glass <sjg@chromium.org>, Maxime Chevallier
 <maxime.chevallier@bootlin.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: 8TJqoH26ndimq8ImSQF6QX3tt1MOuWiG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX83CxalYtYTVF
 mK3R7j3WcI6fQeirlQ3dUtETdhKeA9Zbqlge0wrLX7TIvPc87JWEsOZhIsbZ9Z8vya/O8lIieYK
 nmk/dyY5zBaeqSXsaL+h1+Bv0R4LyNM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX13cZZ+8aUwnF
 rMOI38aWUOxzZhH4d7dLVJ5pLoiAs8nVE7RCPw3gNK2n17qciDraVZFCKjvQYNVdu5iMEY6CW+Z
 +zTL1kDKDN0AlILNt08dBMbKCNh5n0D0HiG6u7hwZKJuclh3Lh29KWZWTokMUeFc1c5CyFyfru+
 VkW44mx3MzzfpKXYyb6b00L7VeK5dXJVNUKaTblQcwHWEDSWmbNwA6XigLhJnDofmCthMI6Bnf/
 s+hPDEswJXVL0SqNpAimroTtK3quq4YUH5oD1cya89QFC/0PotvC8yLpKR9j1DS1Qf9uHbbZ2xG
 B78veABh/dE974/K96jieewvwiSXFEqk9yzlS9ofY51ZOsNpysOKe6u3+WT+vsDGTWOho+npG4D
 gP9H5G7pyS5m2d77TkGPNHD1NQk/WEhP6fIRqsJABQ64/NWlQzcr3k7XJB+ygW9KqRtuhoJWXOl
 IqfQBPcm49pL6LGi1Vg==
X-Proofpoint-ORIG-GUID: 8TJqoH26ndimq8ImSQF6QX3tt1MOuWiG
X-Authority-Analysis: v=2.4 cv=ZeuIpcVA c=1 sm=1 tr=0 ts=6b0e8957 cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=l0iWHRpgs5sLHlkKQ1IR:22 a=QXcCYyLzdtTjyudCfB6f:22 a=VwQbUJbxAAAA:8
 a=M5GUcnROAAAA:8 a=WTPGq7MHZBvol-SO-RMA:9 a=QEXdDO2ut3YA:10
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This RFC adds a PCS (Physical Coding Sublayer) uclass and a driver for
the Synopsys DesignWare Ethernet PCS (DW XPCS) that implements it. I
would still like feedback on the interface and on how the driver is
structured. The MAC glue for the MP201 SoC that uses this interface
is posted as a separate RFC series right after this one, and links
back to it.

Background
----------
On SoCs with a DW XPCS between the MAC and the SerDes, the MAC driver
has to configure the PCS and read back its link and auto-negotiation
state to bring up Ethernet links.

Why a PCS uclass
----------------
  Today: every MAC driver has its own XPCS code

    fsl_enetc_xpcs_phy.c   --> XPCS registers
    dwc_eth_qos_intel.c    --> XPCS registers
    sja1105.c              --> XPCS registers
    designware.c (NPCM8xx) --> XPCS registers

  With this series: MAC drivers share one interface

    MP201 MAC glue ----+
    other MAC drivers -+--> PCS uclass --> DW XPCS driver
    (may follow later)

What is in the series
---------------------
  1/2 net: pcs: Add PCS uclass and generic interface
      UCLASS_PCS, include/pcs.h, documentation, a sandbox PCS driver
      and dm tests for the uclass
  2/2 net: pcs: Add Synopsys DesignWare XPCS driver

Architecture
------------
Where the PCS sits in the hardware:

  +---------------------------+
  |  CPU running U-Boot       |
  +---------------------------+
      |                  |
      | MMIO             | MMIO ("indirect" window)
      v                  v
  +-------+         +---------+         +--------------+
  |  MAC  |<------->| DW XPCS |<------->| PMA / SerDes |<--> link partner
  +-------+         +---------+         +--------------+
           MAC-PCS              PMA
           interface            interface
  The SerDes (PMA) is set up by the platform, not by this series.

How the software is layered:

  +----------------------------------------------------+
  | network core, Ethernet uclass (UCLASS_ETH)         |
  +----------------------------------------------------+
                             |
                             v
  +----------------------------------------------------+
  | MAC driver + SoC glue         (follow-up: MP201)   |
  +----------------------------------------------------+
                             | include/pcs.h
  ================ added by this series ================
                             v
  +----------------------------------------------------+
  | PCS uclass (UCLASS_PCS)                   patch 1  |
  +----------------------------------------------------+
                |                            |
                v                            v
  +--------------------------+  +------------------------+
  | DW XPCS driver  (patch 2)|  | sandbox PCS driver     |
  | "snps,dw-xpcs" binding   |  | for the dm tests (p. 1)|
  +--------------------------+  +------------------------+

Interface
---------
struct pcs_ops has set_config(), get_state() and disable(), with a
wrapper for each in include/pcs.h. struct pcs_config selects the
interface mode (iface) and the negotiation mode (neg_mode: none,
in-band or out-of-band). struct pcs_state reports link,
auto-negotiation status and speed. The semantics are documented in
doc/develop/driver-model/pcs.rst.

Supported modes
---------------
  iface                           neg_mode        AN         Mbps
  PHY_INTERFACE_MODE_1000BASEKX   PCS_NEG_INBAND  Clause 37  1000
  PHY_INTERFACE_MODE_10GBASER     PCS_NEG_NONE    none       10000
  PHY_INTERFACE_MODE_10GKR        PCS_NEG_INBAND  Clause 73  10000
  Any other iface is rejected with -EINVAL, a wrong neg_mode for a
  supported iface with -EOPNOTSUPP. A rejected request leaves the PCS
  as it was.

Other users of the Synopsys XPCS in the tree
--------------------------------------------
The same IP is already programmed by hand in:
  drivers/net/fsl_enetc_xpcs_phy.c   NXP ENETC, over MDIO
  drivers/net/dwc_eth_qos_intel.c    Intel mGBE, over MDIO
  drivers/net/sja1105.c              NXP SJA1105/SJA1110, over SPI
  drivers/net/designware.c           NPCM8xx only, MMIO (indirect page)
I did not convert the Airoha PCS driver, since I have no Airoha
hardware to validate a conversion. The MP201 glue is the first in-tree
user of this interface.

Origin of the code
------------------
The programming sequences (Clause 73 AN, 10GBASE-R and 1000BASE-KX)
are written from the Synopsys DesignWare Ethernet PCS databook. The
register and bit names and some small parts of the design are taken
from the Linux drivers/net/pcs/pcs-xpcs*.c driver. The code is not
based on the proposed Linux series. The Synopsys copyright from the
Linux file is kept in the file header.

Testing
-------
Tested on the Synopsys VDK emulator: probe, pcs_set_config() for the
three modes, pcs_get_state() and pcs_disable(). This covers the
register programming sequence only. No packet I/O was tested, and it
has not been tested on real hardware.
The uclass is covered by dm tests that use a sandbox PCS driver
(ut dm pcs_*). The XPCS driver itself has no sandbox emulation.
Builds on sandbox and qemu_arm64.

Not done
--------
 - More interface modes. They are planned for the same driver, as
   further cases in the mode validation and mode programming of
   pcs-xpcs.c: 10G SFP+ (copper with auto-negotiation, and optical
   SR/LR/DR/ER), 2.5GBASE-KX, 2.5GBASE-X, 1000BASE-CR, USXGMII,
   HS-SGMII and SGMII.
 - Clause 73 Next Pages
 - MDIO access and the "direct" register mapping
 - Clocks and the interrupt of the binding
 - External PHY handling. How the PCS and an external PHY between it
   and the link partner are configured together (interface mode, and
   which side negotiates) is not designed yet. It is planned as a
   follow-up to this interface.
 - PMA/SerDes initialisation, which must be done before
   pcs_set_config() (see doc/develop/driver-model/pcs-xpcs.rst)

Changes in v2:
- Add a dedicated UCLASS_PCS instead of using UCLASS_MISC (Peter, Tom)
- Add SPDX headers and the Linux copyright (Tom)
- Add documentation: pcs.rst, pcs-xpcs.rst and the API page (Tom)
- Build the driver on sandbox, and add a sandbox PCS driver with dm
  tests for the uclass (Tom, Peter)
- Replace the an_mode and speed fields of struct pcs_config with iface
  and neg_mode
- Probe: do not compare the device ID with a fixed value, because it
  holds the OUI set by the SoC integrator. Read it from the PCS MMD
  instead of the PMA/PMD MMD, and log it at debug level
- Clause 37: set the restart bit together with the enable bit
- List the other in-tree users of the XPCS (Peter)
- Link to v1: https://lore.kernel.org/u-boot/20261028100259.2491887-1-akashn@marvell.com/

Signed-off-by: Akash Nair <akashn@marvell.com>
---
Akash Nair (2):
      net: pcs: Add PCS uclass and generic interface
      net: pcs: Add Synopsys DesignWare XPCS driver

 arch/sandbox/dts/test.dts             |   8 +
 configs/sandbox_defconfig             |   3 +
 doc/api/index.rst                     |   1 +
 doc/api/pcs.rst                       |  11 +
 doc/develop/driver-model/index.rst    |   2 +
 doc/develop/driver-model/pcs-xpcs.rst | 193 ++++++++
 doc/develop/driver-model/pcs.rst      | 225 +++++++++
 drivers/net/Kconfig                   |   1 +
 drivers/net/Makefile                  |   1 +
 drivers/net/pcs/Kconfig               |  34 ++
 drivers/net/pcs/Makefile              |   8 +
 drivers/net/pcs/pcs-sandbox.c         |  91 ++++
 drivers/net/pcs/pcs-uclass.c          |  53 ++
 drivers/net/pcs/pcs-xpcs.c            | 878 ++++++++++++++++++++++++++++++++++
 include/dm/uclass-id.h                |   1 +
 include/pcs.h                         | 137 ++++++
 test/dm/Makefile                      |   1 +
 test/dm/pcs.c                         | 133 +++++
 18 files changed, 1781 insertions(+)
---
base-commit: 42680af8d15bb49201b298ab5f62058051c13083
change-id: 20261028-rfc-net-pcs-driver-bbdb1b58ddff

Best regards,
--  
Akash Nair <akashn@marvell.com>

