Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89009606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 05:45:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HNYFNWwM;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=HUsAtIGl
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5B78E6061E;
	Tue, 15 Dec 2026 05:45:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4tqjV8tnjpVp; Tue, 15 Dec 2026 05:45:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 00A3D606EE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797313536;
	b=DK7uIINnh/Xcx/6u5Ti0kB8dLfbpBkfCLDWN0G35dVaq1kIOzIwkDn3w9CFKPXgFRchL
	 3mv5Bao07cIl5k+8s8lu5C25AeIyJaluk6NvDoqHd7qePsE+6h7ZQYlnlX7xTAMmy9mmW
	 OQF88kIIWNn60KQ2wUqWV3EDuiZrB/LCqLjcNchTkZGOTXgn02h+N+ofFKuSKIDGLcajI
	 5HxZJCYCvPnGFgHlRDpehkcAuW/hSxFjFWyWcUmM3+bRirgBLzsxcpHwCoY9V9/tXtxgK
	 dGu0npOUz2c0tBF05yWI5MpMYAJ5yh1kZOenIO9HQxzKp00FL15GWcfXOuX+8RQwYhw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797313536;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=gnoHAr5a9wfPqy9MPcqrSnwkzhqXWqL72pTUHYCKaaQ=;
	b=hP2MLqqF2HHTyVuxSuU5LoOnPQ+e2qftaarKr8hrM5K8WwFJkGg1D76pu/72Cr+HnAFk
	 binwU1FBy8lmmj9EuXzMW+3gVTPTckuPd9i+Oe9LaLDrerXsPnjQBUBRAM9gp2e5eQpzz
	 lcLea5T9UMCTvR+L0z+sEqeVPZ/gPgb+LoOoBjcSUhsRTibJHK3acUGXn96llytB4jo9L
	 Ww8SXsEonQEP/ZUibeL21hlSpUZkqWNgQ+4IeP25pr+JczoecxjZQWO6PfWNKxFGkxGPd
	 UtTV2s2fQ3rDIcafnMpT3UGPo+KdCuijC7jm9b5W8JBnUL8e2MQm8GGFwaBaN5XbS7A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797313536;
	bh=gnoHAr5a9wfPqy9MPcqrSnwkzhqXWqL72pTUHYCKaaQ=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HNYFNWwMH4m+ajArkBdKbsmnbT1cExsmwi6dR/mGa/l3esiPKTff27jqTSKkKph+S
	 o47jpzZnnKXwyBPr3UnYe33hV222Ckr64uWlDU0+GrBut6zdu5V6biJ1BkJPiIH0sU
	 7aDH4kA4c+4kmttfV0rnwXOdLBsuX82MRIyRRxt6ZIC8+csv2d4JCTGYSyOGtjRx+B
	 sjxgBfpRQrLgMXHwgwF0YrHep8EjuI+ICRe1QXDVPPL2jhQUARj6vtUKtktFmLOoKw
	 7PIciOu2MX7PBC6LCsIuOnwEH65uD2bCjNGvfB/e0tH8RvQxOT1wNfPFEtc6Rk2euO
	 +SlU79ZMtW9ug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 00A3D606EE;
	Tue, 15 Dec 2026 05:45:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 80FF325C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 05:45:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 66BC3400AC
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 05:45:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uhT9OEuROf8t for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 05:45:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1AAE84005F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=67.231.156.173
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=67.231.156.173;
 helo=mx0b-0016f401.pphosted.com;
 envelope-from=prvs=3809abfed6=akashn@marvell.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=marvell.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256
 header.s=pfpt0220 header.b=HUsAtIGl
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com
 [67.231.156.173])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1AAE84005F
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 05:45:31 +0000 (UTC)
Received: from pps.filterd (m0431383.ppops.net [127.0.0.1])
 by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF3I5lG241984; Mon, 14 Dec 2026 21:45:25 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pfpt0220; bh=g
 noHAr5a9wfPqy9MPcqrSnwkzhqXWqL72pTUHYCKaaQ=; b=HUsAtIGlG+XuchRYJ
 lrCUJ3MOK9MzSPkLTcf5z2mG3fS6nJsQzlFueoRlkj3/N1R/bzWlfUraq8zPYwFn
 4iZmMT8GoAg63QjxTBaU/9swoP617kIpQ6O9/FOO4mzwaccqhtaLbJvDXjXL/xax
 HRtvsPXjriev2rn00cQMbCVP8OPi/gIn2y9jTFWZWpy1pDZNJguT//NXN7/HMViN
 J2gK9SGG1dUDmD9iuZanBEwaHmKymoXl+fIA8ghAPUHPS7HfaL61YRgFh3PeT0u/
 5CrK3MTTr1IJTBJdFCqdmLIkeKLgs6fy41rTysukFcCLnjnst+tydBrFd2F6n5WE
 YE1Dw==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
 by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jjd8ecyf4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 14 Dec 2026 21:45:24 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Mon, 14 Dec 2026 21:45:24 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Mon, 14 Dec 2026 21:45:24 -0800
Received: from [127.0.1.1] (unknown [10.29.36.146])
 by maili.marvell.com (Postfix) with ESMTP id 616AE3F709A;
 Mon, 14 Dec 2026 21:45:20 -0800 (PST)
From: Akash Nair <akashn@marvell.com>
Date: Tue, 15 Dec 2026 05:45:10 +0000
Subject: [PATCH v2 2/4] net: pcs: Add Synopsys DesignWare XPCS driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261215-pcs_mac_glue-v2-2-45e91f62aafc@marvell.com>
References: <20261215-pcs_mac_glue-v2-0-45e91f62aafc@marvell.com>
In-Reply-To: <20261215-pcs_mac_glue-v2-0-45e91f62aafc@marvell.com>
To: <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>, Jerome Forissier <jerome.forissier@arm.com>,
 Akash Nair <akashn@marvell.com>, Ratheesh Kannoth <rkannoth@marvell.com>,
 Abishake Sivasanmugam <asivasanmuga@marvell.com>,
 Naveen Mamindlapalli <naveenm@marvell.com>, Peter Robinson
 <pbrobinson@gmail.com>, Marek Vasut <marek.vasut@mailbox.org>, Alice Guo
 <alice.guo@oss.nxp.com>, Simon Glass <sjg@chromium.org>, Maxime Chevallier
 <maxime.chevallier@bootlin.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: lf0gEjQvBUztCJbBgmx3YzM5U8hvbZvD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyMiBTYWx0ZWRfX9FrV6AlGYMEy
 vttrfYtFKKqHIza0yRhQ3a3DEwf/YecDS7GeRl6KQg4v845O2VCU3EN5dim8fQ08FpS6KSN2RNb
 wWTNNebBnCeiAxShjXLGBcSLjaEZ5Far/BKyeaMKeiT6JBw8CRO6enjWVD9eSUtMQIsnvRSzmDq
 HG7XjjYwVDxusz3Rg+kkSkCtVR50sxfSg5fkRZVtwFdLZ+PyO52eSseSS9QjXyG/KE3wOeyqvo8
 ypSt3iW/NyFElGMl8lqTLwVEA0EwE58hxppPdG2I707aBJE2BiEvrohwOgS1R7+ePaFDunc0y0a
 bhM5UVj5UXjW4+kNZXiNIABm2bzFbLr2ah1Ybhf11z+YYyFm50HosVRsGyk7dqb7bESjrh4htxC
 6T/Tf5M99pX/A/oorIMKlKF4Rbg1Bxaz/36BvStRpkG3LYLvIvP7sLJlH+yfRk1JXJq2zp1HA69
 CNysObpgMC5Y0k0KhEw==
X-Proofpoint-ORIG-GUID: lf0gEjQvBUztCJbBgmx3YzM5U8hvbZvD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyMiBTYWx0ZWRfX1W68wKBVZwyq
 BR6jvDC+GlbBL2ihyCLLdszTpNf3IcujDqeFFmWrDjzKKm4ABYHKL6488p823jTe71bPcc8yBEO
 3IevU3tvo2rM29VUTELHmI/WI10m4OM=
X-Authority-Analysis: v=2.4 cv=EMWTQFZC c=1 sm=1 tr=0 ts=6b20d3f4 cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=l0iWHRpgs5sLHlkKQ1IR:22 a=qit2iCtTFQkLgVSMPQTB:22 a=M5GUcnROAAAA:8
 a=vwLU7ZuzgTj2y9fyLboA:9 a=JQtEteWaf1Z71IdW:21 a=QEXdDO2ut3YA:10
 a=OBjm3rFKGHvpk9ecZwUJ:22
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

Add a driver for the Synopsys DesignWare Ethernet PCS (DW XPCS) that
implements the PCS uclass interface in <pcs.h>. It matches the existing
"snps,dw-xpcs" binding.

The Clause 45 registers are accessed through the memory mapped
indirect window ("indirect" reg, reg-io-width = <4>). The driver
selects the page of each register and caches it.

Supported modes:
- 1000BASE-KX with Clause 37 auto-negotiation
- 10GBASE-R at fixed speed, without auto-negotiation
- 10GBASE-KR with Clause 73 auto-negotiation

The driver is written from the Synopsys DesignWare Ethernet PCS
databook. The Linux drivers/net/pcs/pcs-xpcs.c driver was used as a
reference for the register names and for a few of the programming
sequences and their handling.

The PCS is only probed. The MAC driver configures it with
pcs_set_config().

Add documentation, and enable the driver in sandbox_defconfig so that
it is build-tested.

Signed-off-by: Akash Nair <akashn@marvell.com>
---
Changes in v2:
- Drop the sentence saying the driver has no in-tree user yet
- State the origin of the code: databook, with Linux as a reference
- Drop two detail paragraphs from the message (the device ID and the
  Clause 37 restart bit)
---
 configs/sandbox_defconfig             |   1 +
 doc/develop/driver-model/index.rst    |   1 +
 doc/develop/driver-model/pcs-xpcs.rst | 195 ++++++++
 doc/develop/driver-model/pcs.rst      |   6 +-
 drivers/net/pcs/Kconfig               |  13 +
 drivers/net/pcs/Makefile              |   1 +
 drivers/net/pcs/pcs-xpcs.c            | 878 ++++++++++++++++++++++++++++++++++
 7 files changed, 1092 insertions(+), 3 deletions(-)

diff --git a/configs/sandbox_defconfig b/configs/sandbox_defconfig
index 0485719827c..d7e4b639cba 100644
--- a/configs/sandbox_defconfig
+++ b/configs/sandbox_defconfig
@@ -295,6 +295,7 @@ CONFIG_NVMXIP_QSPI=y
 CONFIG_MULTIPLEXER=y
 CONFIG_MUX_MMIO=y
 CONFIG_PCS=y
+CONFIG_PCS_XPCS=y
 CONFIG_PCS_SANDBOX=y
 CONFIG_NVME_PCI=y
 CONFIG_PCI_REGION_MULTI_ENTRY=y
diff --git a/doc/develop/driver-model/index.rst b/doc/develop/driver-model/index.rst
index be267ede9e7..1f965e5963e 100644
--- a/doc/develop/driver-model/index.rst
+++ b/doc/develop/driver-model/index.rst
@@ -24,6 +24,7 @@ subsystems
    of-plat
    pci-info
    pcs
+   pcs-xpcs
    pmic-framework
    remoteproc-framework
    serial-howto
diff --git a/doc/develop/driver-model/pcs-xpcs.rst b/doc/develop/driver-model/pcs-xpcs.rst
new file mode 100644
index 00000000000..447020db2a6
--- /dev/null
+++ b/doc/develop/driver-model/pcs-xpcs.rst
@@ -0,0 +1,195 @@
+.. SPDX-License-Identifier: GPL-2.0+
+.. Copyright (C) 2026 Marvell International Ltd.
+
+Synopsys DesignWare XPCS Driver
+===============================
+
+The driver in ``drivers/net/pcs/pcs-xpcs.c`` supports the Synopsys DesignWare
+Ethernet PCS (DW XPCS). It is a driver of the PCS uclass, which is described
+in :doc:`pcs`, and it matches the ``snps,dw-xpcs`` compatible. Its Kconfig
+symbol is ``CONFIG_PCS_XPCS``, which depends on ``CONFIG_PCS``.
+
+Supported modes
+---------------
+
+The driver supports the following combinations. Any other request is rejected
+before the hardware is touched. A supported interface mode with another
+negotiation mode fails with ``-EOPNOTSUPP``. An unsupported interface mode, or
+a NULL config, fails with ``-EINVAL``. ``PCS_NEG_OUTBAND`` is not accepted for
+any mode.
+
+=============================  ==============  ============  ===========
+Interface mode                 neg_mode        Speed (Mbps)  Negotiation
+=============================  ==============  ============  ===========
+PHY_INTERFACE_MODE_1000BASEKX  PCS_NEG_INBAND  1000          Clause 37
+PHY_INTERFACE_MODE_10GBASER    PCS_NEG_NONE    10000         none
+PHY_INTERFACE_MODE_10GKR       PCS_NEG_INBAND  10000         Clause 73
+=============================  ==============  ============  ===========
+
+Devicetree
+----------
+
+The driver uses the existing ``snps,dw-xpcs`` binding in
+``dts/upstream/Bindings/net/pcs/snps,dw-xpcs.yaml``, but it implements only
+part of it. These rules are checked when the device is probed, and the probe
+fails if one is not met:
+
+* ``reg-names`` must contain ``"indirect"``, and the matching ``reg`` entry is
+  the register window.
+* The ``indirect`` window must be at least 1 KiB.
+* ``reg-io-width`` must be ``<4>``. The binding default of 2 is rejected, so
+  the property cannot be left out.
+
+The ``clocks`` and ``interrupts`` properties are not used. The driver does not
+enable any clock, so the clocks of the PCS must already be running when it
+probes. The ``gen*-PMA`` compatibles of the binding are not matched, and the
+``direct`` register mapping is not supported.
+
+Example node::
+
+    pcs@1f05d000 {
+            compatible = "snps,dw-xpcs";
+            reg = <0x1f05d000 0x1000>;
+            reg-names = "indirect";
+            reg-io-width = <4>;
+    };
+
+How the registers are accessed
+------------------------------
+
+The XPCS registers are Clause 45 registers, in the PMA/PMD (MMD 1), PCS
+(MMD 3), auto-negotiation (MMD 7) and vendor specific 2 (MMD 0x1f) devices.
+They are reached through the memory mapped indirect window:
+
+* The byte address of a register is ``((mmd << 16) | reg) << 2``.
+* The page is ``byte address >> 10``. The driver writes it to the page
+  register, at offset ``0x3fc`` of the window.
+* The register is then accessed at ``byte address & 0x3ff`` in the window.
+  Accesses are 32 bits wide and only the low 16 bits are used.
+
+The driver remembers the selected page, so it writes the page register only
+when the page changes. The driver has no locking. Do not call it from two
+places at the same time.
+
+Probe
+-----
+
+At probe the driver maps the window, waits for the PCS to come out of reset
+(up to 100 ms) and reads the Clause 45 device ID of the PCS MMD. The ID holds
+the OUI set by the SoC integrator, so the driver does not compare it with a
+fixed value. Probe fails only if the ID cannot be read. It does not configure a
+mode. A PCS that is not configured reports all state as 0 until the MAC driver
+calls ``pcs_set_config()``.
+
+Configuring a mode
+------------------
+
+``pcs_set_config()`` does the following, in this order:
+
+1. Check the request, as described in `Supported modes`_. Nothing has been
+   changed in the PCS or in the driver state if it fails here.
+2. Power the PCS up if it is powered down, and wait for it to be ready.
+3. Mark the PCS as not configured, and drop any remembered auto-negotiation
+   event.
+4. Stop every auto-negotiation, and drop what the previous mode left in the
+   registers.
+5. Select the PCS type and the speed bits for the interface mode.
+6. Power cycle the PCS to latch the mode: set low-power, wait 1 ms, clear it
+   and wait for the PCS to be ready.
+7. Start the auto-negotiation of the mode, if it has one:
+
+   * Clause 37, for 1000BASE-KX. The PCS is put in 1000BASE-X mode and Clause
+     37 auto-negotiation is enabled.
+   * Clause 73, for 10GBASE-KR. The PCS advertises 10GBASE-KR only, with no
+     Next Page, and auto-negotiation is restarted.
+   * Nothing, for 10GBASE-R.
+
+8. Remember the interface mode and its speed, so that ``pcs_get_state()``
+   reports them.
+
+If a step after step 3 fails, the PCS is left marked as not configured. The
+driver does not undo the writes that already happened. Call
+``pcs_set_config()`` again with a valid request, or ``pcs_disable()``.
+
+Waits
+~~~~~
+
+All the waits are bounded:
+
+* After reset, in probe: up to 100 ms.
+* After power-up: 10 ms, then up to 100 ms for the PCS to be ready.
+* After setting low-power: 1 ms.
+
+Reading the state
+-----------------
+
+``pcs_get_state()`` reads the registers once and returns. A PCS that is
+powered down or not configured reports ``link``, ``an_complete`` and
+``speed_mbps`` as 0.
+
+Otherwise ``speed_mbps`` is the speed of the configured mode. The link bit is
+latched low after a link drop until it is read, so the driver reads it twice
+and reports the second value.
+
+What ``an_complete`` and the error return mean depends on the mode:
+
+1000BASE-KX (Clause 37)
+    ``an_complete`` becomes true when the completion event is seen. The event
+    is cleared as it is read and remembered, so ``an_complete`` stays true
+    until the link goes down without a new completion.
+
+10GBASE-KR (Clause 73)
+    The events of the auto-negotiation status register are read and cleared
+    on each call. When a page is received, the driver checks the base page
+    of the link partner. ``pcs_get_state()`` returns ``-EPROTONOSUPPORT`` if
+    the link partner cannot do 10GBASE-KR, and ``-EOPNOTSUPP`` if either side
+    uses Next Pages. The error is remembered and returned on every call, until
+    a new page is received and checked again, or until ``pcs_set_config()``
+    or ``pcs_disable()`` is called. A failed negotiation is reported as an
+    error, so it does not look like a negotiation that is not complete yet.
+
+10GBASE-R
+    There is no auto-negotiation, so ``an_complete`` is always false.
+
+Disabling
+---------
+
+``pcs_disable()`` stops every auto-negotiation, marks the PCS as not
+configured and puts it in low-power. It does nothing if the PCS is already
+powered down. ``pcs_set_config()`` powers the PCS up again.
+
+Limitations
+-----------
+
+* Only the three modes of `Supported modes`_ are implemented. More interface
+  modes are planned.
+* A link partner that uses Clause 73 Next Pages is rejected. Support for Next
+  Pages is planned.
+* Registers are accessed only through the memory mapped indirect window. MDIO
+  access and the ``direct`` mapping are not supported. They are planned.
+* The clocks and the interrupt of the binding are not used, and they are not
+  needed. The clocks must already be running when the driver probes, and
+  ``pcs_get_state()`` polls the status registers instead of using the
+  interrupt.
+* The driver does not initialise the PMA or the SerDes. They must be ready
+  before ``pcs_set_config()`` is called, see :doc:`pcs`.
+
+Adding a mode
+~~~~~~~~~~~~~
+
+A new interface mode of the same IP is added to this driver. It is accepted in
+``xpcs_validate_cfg()``. ``xpcs_set_config()`` programs it and starts the
+auto-negotiation it needs, and ``pcs_get_state()`` reports its link status and
+auto-negotiation result. The new combination is also added to the table in
+`Supported modes`_.
+
+References
+----------
+
+* IEEE 802.3 Clause 37 (1000BASE-X auto-negotiation), Clause 45 (MDIO
+  registers) and Clause 73 (backplane auto-negotiation).
+* ``dts/upstream/Bindings/net/pcs/snps,dw-xpcs.yaml``, the devicetree binding.
+* Synopsys DesignWare Ethernet PCS databook, the main source of the driver.
+* ``drivers/net/pcs/pcs-xpcs.c`` of the Linux kernel, used as a reference
+  for the register names and for a few of the programming sequences and
+  their handling.
diff --git a/doc/develop/driver-model/pcs.rst b/doc/develop/driver-model/pcs.rst
index cc7428c42dd..8d9c8c2fbd2 100644
--- a/doc/develop/driver-model/pcs.rst
+++ b/doc/develop/driver-model/pcs.rst
@@ -7,7 +7,7 @@ Ethernet PCS Driver Guide
 This guide describes the PCS uclass (``UCLASS_PCS``). It explains how a MAC
 driver uses a PCS and how to write a PCS driver. The reference for every
 function and structure is in :doc:`/api/pcs`. The Synopsys DesignWare XPCS
-driver is the first driver of the uclass.
+driver, the first driver of the uclass, is described in :doc:`pcs-xpcs`.
 
 Overview
 --------
@@ -115,8 +115,8 @@ valid.
 ``pcs_get_state()`` does not block. It reads the status once and returns, and
 it does not use the event, cyclic or ``schedule()`` interfaces. The caller
 decides how often to call it, normally from the link wait loop of the MAC
-driver. The only waits in a PCS driver are the bounded ones in probe and
-``pcs_set_config()``.
+driver. The only waits in a PCS driver are the bounded ones in probe,
+``pcs_set_config()`` and ``pcs_disable()``.
 
 Using a PCS from a MAC driver
 -----------------------------
diff --git a/drivers/net/pcs/Kconfig b/drivers/net/pcs/Kconfig
index 5c8aad4d445..7eb8f98ffa1 100644
--- a/drivers/net/pcs/Kconfig
+++ b/drivers/net/pcs/Kconfig
@@ -13,6 +13,19 @@ config PCS
 
 	  Enable this if a MAC driver on the board needs a PCS driver.
 
+config PCS_XPCS
+	bool "Synopsys DesignWare Ethernet PCS (XPCS)"
+	depends on PCS
+	help
+	  Support the Synopsys DesignWare Ethernet PCS (DWC XPCS), accessed
+	  through its memory-mapped indirect register window.
+
+	  Supported modes are 1000BASE-KX, 10GBASE-R and 10GBASE-KR. The PCS
+	  is configured by the MAC driver through the generic interface in
+	  <pcs.h>.
+
+	  Enable this if the board has a "snps,dw-xpcs" device.
+
 config PCS_SANDBOX
 	bool "Sandbox PCS driver"
 	depends on SANDBOX && PCS
diff --git a/drivers/net/pcs/Makefile b/drivers/net/pcs/Makefile
index dcc2bd7430c..264a0ab3f36 100644
--- a/drivers/net/pcs/Makefile
+++ b/drivers/net/pcs/Makefile
@@ -4,4 +4,5 @@
 #
 
 obj-$(CONFIG_PCS) += pcs-uclass.o
+obj-$(CONFIG_PCS_XPCS) += pcs-xpcs.o
 obj-$(CONFIG_PCS_SANDBOX) += pcs-sandbox.o
diff --git a/drivers/net/pcs/pcs-xpcs.c b/drivers/net/pcs/pcs-xpcs.c
new file mode 100644
index 00000000000..4dcfd5ddfd9
--- /dev/null
+++ b/drivers/net/pcs/pcs-xpcs.c
@@ -0,0 +1,878 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2026 Marvell International Ltd.
+ * Copyright (c) 2020 Synopsys, Inc. and/or its affiliates.
+ *
+ * Synopsys DesignWare Ethernet PCS (XPCS) driver
+ */
+
+#define LOG_CATEGORY UCLASS_PCS
+
+#include <dm.h>
+#include <errno.h>
+#include <pcs.h>
+#include <asm/io.h>
+#include <dm/device_compat.h>
+#include <linux/bitfield.h>
+#include <linux/bitops.h>
+#include <linux/delay.h>
+#include <linux/iopoll.h>
+#include <linux/sizes.h>
+#include <linux/types.h>
+
+/**
+ * struct dw_xpcs - XPCS controller state
+ * @dev: owning device, used for debug messages
+ * @base: mapped XPCS register window
+ * @cur_page: currently selected indirect-access page
+ * @iface: interface mode programmed by the last xpcs_set_config(), or
+ *	PHY_INTERFACE_MODE_NA when not configured
+ * @speed_mbps: speed of @iface, 0 when not configured
+ * @powered_down: the PCS is in power-down.
+ * @an_done: AN completed (Clause 37 or 73), latched from the AN interrupt
+ *	status
+ * @an_err: Clause 73 AN failed, latched from the link partner base page
+ */
+struct dw_xpcs {
+	struct udevice		*dev;
+	void __iomem		*base;
+	u32			cur_page;
+	phy_interface_t		iface;
+	int			speed_mbps;
+	bool			powered_down;
+	bool			an_done;
+	int			an_err;
+};
+
+/* Driver constants */
+#define DW_XPCS_PAGE_INVALID	0xFFFFFFFFu
+#define DW_XPCS_SPEED_1G	1000
+#define DW_XPCS_SPEED_10G	10000
+
+/*
+ * Power transitions.
+ */
+#define DW_XPCS_PDOWN_DELAY_MS	1
+#define DW_XPCS_PUP_DELAY_MS	10
+#define DW_XPCS_PUP_TMO_US	100000
+#define DW_XPCS_RST_TMO_US	100000
+#define DW_XPCS_POLL_INTERVAL_US	100
+
+/*
+ * Indirect access: MMD and register number to window offset.
+ */
+#define DW_XPCS_REG_MASK		GENMASK(15, 0)
+#define DW_XPCS_MMD_SHIFT		16
+#define DW_XPCS_REG_STRIDE_SHIFT	2
+#define DW_XPCS_REG_IO_WIDTH		4
+#define DW_XPCS_REG_IO_WIDTH_DEFAULT	2
+#define DW_XPCS_MIN_REG_SZ		SZ_1K
+
+#define DW_XPCS_CANON(mmd, reg)	(((u32)(mmd) << DW_XPCS_MMD_SHIFT) | \
+				 ((reg) & DW_XPCS_REG_MASK))
+#define DW_XPCS_IND_SENTINEL	0x3FCu
+#define DW_XPCS_IND_PAGE_SHIFT	10
+#define DW_XPCS_IND_PAGE_MASK	GENMASK(12, 0)
+#define DW_XPCS_IND_OFF_MASK	GENMASK(9, 0)
+#define DW_XPCS_IND_PAGE(byte)	(((byte) >> DW_XPCS_IND_PAGE_SHIFT) & \
+				 DW_XPCS_IND_PAGE_MASK)
+#define DW_XPCS_IND_OFF(byte)	((byte) & DW_XPCS_IND_OFF_MASK)
+
+/* MMD (Clause 45 device) numbers */
+#define DW_XPCS_MMD_PMA_PMD	0x01
+#define DW_XPCS_MMD_PCS		0x03
+#define DW_XPCS_MMD_AN		0x07
+#define DW_XPCS_MMD_VEND2	0x1F
+
+/*
+ * Clause 45 device identifier registers, the same in every MMD.
+ */
+#define DW_XPCS_DEV_ID1		0x0002
+#define DW_XPCS_DEV_ID2		0x0003
+#define DW_XPCS_DEV_ID1_SHIFT	16
+
+/*
+ * Speed selection bits.
+ */
+#define DW_XPCS_CTRL1_SS13			BIT(13)
+#define DW_XPCS_CTRL1_SS6			BIT(6)
+#define DW_XPCS_CTRL1_SS_MASK			(DW_XPCS_CTRL1_SS13 | \
+						 DW_XPCS_CTRL1_SS6)
+#define DW_XPCS_CTRL1_SS_1G			DW_XPCS_CTRL1_SS6
+#define DW_XPCS_CTRL1_SS_10G			(DW_XPCS_CTRL1_SS13 | \
+						 DW_XPCS_CTRL1_SS6)
+
+/* ---- PMA/PMD MMD (device 1) ---- */
+#define DW_XPCS_SR_PMA_CTRL1			0x0000
+
+#define DW_XPCS_VR_PMA_DIG_CTRL1		0x8000
+#define DW_XPCS_VR_PMA_DIG_CTRL1_CL72_AUTO	BIT(0)
+
+/* ---- PCS / XS-PCS MMD (device 3) ---- */
+#define DW_XPCS_SR_XS_PCS_CTRL1			0x0000
+#define DW_XPCS_SR_XS_PCS_CTRL1_RST		BIT(15)
+#define DW_XPCS_SR_XS_PCS_CTRL1_LPM		BIT(11)
+
+#define DW_XPCS_SR_XS_PCS_STS1			0x0001
+#define DW_XPCS_SR_XS_PCS_STS1_LSTATUS		BIT(2)
+
+#define DW_XPCS_SR_XS_PCS_CTRL2			0x0007
+#define DW_XPCS_SR_XS_PCS_CTRL2_TYPE_MASK	GENMASK(3, 0)
+
+#define DW_XPCS_SR_XS_PCS_CTRL2_TYPE_10GBASEX	0x1
+#define DW_XPCS_SR_XS_PCS_CTRL2_TYPE_10GBASER	0x0
+
+#define DW_XPCS_VR_XS_PCS_DIG_CTRL1		0x8000
+#define DW_XPCS_VR_XS_PCS_DIG_CTRL1_CL37_BP	BIT(12)
+
+/* ---- AN MMD (device 7) ---- */
+#define DW_XPCS_SR_AN_CTRL			0x0000
+#define DW_XPCS_SR_AN_CTRL_AN_EN		BIT(12)
+#define DW_XPCS_SR_AN_CTRL_RSTRT_AN		BIT(9)
+
+#define DW_XPCS_SR_AN_ADV1			0x0010
+#define DW_XPCS_SR_AN_ADV1_SELECTOR		0x0001
+#define DW_XPCS_SR_AN_ADV1_NP			BIT(15)
+
+#define DW_XPCS_SR_AN_ADV2			0x0011
+#define DW_XPCS_SR_AN_ADV2_10GKR		BIT(7)
+
+#define DW_XPCS_SR_AN_ADV3			0x0012
+
+#define DW_XPCS_SR_AN_LP_ABL1			0x0013
+#define DW_XPCS_SR_AN_LP_ABL1_NP		BIT(15)
+
+#define DW_XPCS_SR_AN_LP_ABL2			0x0014
+#define DW_XPCS_SR_AN_LP_ABL2_10GKR		BIT(7)
+
+#define DW_XPCS_VR_AN_INTR			0x8002
+#define DW_XPCS_VR_AN_INTR_CMPLT		BIT(0)
+#define DW_XPCS_VR_AN_INTR_INC_LINK		BIT(1)
+#define DW_XPCS_VR_AN_INTR_PG_RCV		BIT(2)
+#define DW_XPCS_VR_AN_INTR_ALL			(DW_XPCS_VR_AN_INTR_CMPLT | \
+						 DW_XPCS_VR_AN_INTR_INC_LINK | \
+						 DW_XPCS_VR_AN_INTR_PG_RCV)
+
+#define DW_XPCS_SR_MII_CTRL			0x0000
+#define DW_XPCS_SR_MII_CTRL_AN_ENABLE		BIT(12)
+#define DW_XPCS_SR_MII_CTRL_RESTART_AN		BIT(9)
+
+#define DW_XPCS_SR_MII_STS			0x0001
+#define DW_XPCS_SR_MII_STS_LSTATUS		BIT(2)
+
+#define DW_XPCS_VR_MII_AN_CTRL			0x8001
+#define DW_XPCS_VR_MII_AN_CTRL_MII_AN_INTR_EN	BIT(0)
+#define DW_XPCS_VR_MII_AN_CTRL_PCS_MODE_MASK	GENMASK(2, 1)
+#define DW_XPCS_VR_MII_AN_CTRL_PCS_MODE_1000X	0x0
+
+#define DW_XPCS_VR_MII_AN_INTR_STS		0x8002
+#define DW_XPCS_VR_MII_AN_INTR_STS_CL37_ANCMPLT	BIT(0)
+
+static void xpcs_set_page(struct dw_xpcs *xpcs, u32 byteaddr)
+{
+	u32 page = DW_XPCS_IND_PAGE(byteaddr);
+
+	if (page != xpcs->cur_page) {
+		writel(page, xpcs->base + DW_XPCS_IND_SENTINEL);
+		xpcs->cur_page = page;
+	}
+}
+
+static int xpcs_read(struct dw_xpcs *xpcs, u8 mmd, u16 reg)
+{
+	u32 byteaddr = DW_XPCS_CANON(mmd, reg) << DW_XPCS_REG_STRIDE_SHIFT;
+
+	xpcs_set_page(xpcs, byteaddr);
+
+	return readl(xpcs->base + DW_XPCS_IND_OFF(byteaddr)) & DW_XPCS_REG_MASK;
+}
+
+static int xpcs_write(struct dw_xpcs *xpcs, u8 mmd, u16 reg, u16 val)
+{
+	u32 byteaddr = DW_XPCS_CANON(mmd, reg) << DW_XPCS_REG_STRIDE_SHIFT;
+
+	xpcs_set_page(xpcs, byteaddr);
+	writel(val, xpcs->base + DW_XPCS_IND_OFF(byteaddr));
+
+	return 0;
+}
+
+static int xpcs_modify(struct dw_xpcs *xpcs, u8 mmd, u16 reg, u16 mask, u16 set)
+{
+	int val;
+
+	val = xpcs_read(xpcs, mmd, reg);
+	if (val < 0)
+		return val;
+
+	return xpcs_write(xpcs, mmd, reg, (val & ~mask) | (set & mask));
+}
+
+static int xpcs_wait_reset_done(struct dw_xpcs *xpcs)
+{
+	int val, ret;
+
+	ret = read_poll_timeout(xpcs_read, val,
+				val < 0 || !(val & DW_XPCS_SR_XS_PCS_CTRL1_RST),
+				DW_XPCS_POLL_INTERVAL_US,
+				DW_XPCS_RST_TMO_US, xpcs,
+				DW_XPCS_MMD_PCS, DW_XPCS_SR_XS_PCS_CTRL1);
+	if (ret)
+		return ret;
+
+	return val < 0 ? val : 0;
+}
+
+/*
+ * Wait for the PCS to leave power-down.
+ */
+static int xpcs_wait_power_up_done(struct dw_xpcs *xpcs)
+{
+	int val, ret;
+
+	mdelay(DW_XPCS_PUP_DELAY_MS);
+
+	ret = read_poll_timeout(xpcs_read, val,
+				val < 0 ||
+				!(val & (DW_XPCS_SR_XS_PCS_CTRL1_LPM |
+					 DW_XPCS_SR_XS_PCS_CTRL1_RST)),
+				DW_XPCS_POLL_INTERVAL_US,
+				DW_XPCS_PUP_TMO_US, xpcs,
+				DW_XPCS_MMD_PCS, DW_XPCS_SR_XS_PCS_CTRL1);
+	if (ret) {
+		dev_dbg(xpcs->dev, "PCS not ready after power-up, CTRL1 %#x\n",
+			val);
+		return ret;
+	}
+
+	return val < 0 ? val : 0;
+}
+
+/*
+ * Switch off every auto-negotiation and drop what a previous mode left in
+ * the registers.
+ */
+static int xpcs_an_stop(struct dw_xpcs *xpcs)
+{
+	int ret;
+
+	ret = xpcs_modify(xpcs, DW_XPCS_MMD_AN, DW_XPCS_SR_AN_CTRL,
+			  DW_XPCS_SR_AN_CTRL_AN_EN, 0);
+	if (ret)
+		return ret;
+
+	ret = xpcs_modify(xpcs, DW_XPCS_MMD_VEND2, DW_XPCS_SR_MII_CTRL,
+			  DW_XPCS_SR_MII_CTRL_AN_ENABLE, 0);
+	if (ret)
+		return ret;
+
+	ret = xpcs_modify(xpcs, DW_XPCS_MMD_PCS, DW_XPCS_VR_XS_PCS_DIG_CTRL1,
+			  DW_XPCS_VR_XS_PCS_DIG_CTRL1_CL37_BP, 0);
+	if (ret)
+		return ret;
+
+	return xpcs_modify(xpcs, DW_XPCS_MMD_PMA_PMD, DW_XPCS_VR_PMA_DIG_CTRL1,
+			   DW_XPCS_VR_PMA_DIG_CTRL1_CL72_AUTO, 0);
+}
+
+/*
+ * Select the speed bits in the PMA/PMD and the PCS control regs.
+ */
+static int xpcs_set_speed_sel(struct dw_xpcs *xpcs, u16 ss)
+{
+	int ret;
+
+	ret = xpcs_modify(xpcs, DW_XPCS_MMD_PMA_PMD, DW_XPCS_SR_PMA_CTRL1,
+			  DW_XPCS_CTRL1_SS_MASK, ss);
+	if (ret)
+		return ret;
+
+	return xpcs_modify(xpcs, DW_XPCS_MMD_PCS, DW_XPCS_SR_XS_PCS_CTRL1,
+			   DW_XPCS_CTRL1_SS_MASK, ss);
+}
+
+static int xpcs_set_mode_1g_kx(struct dw_xpcs *xpcs)
+{
+	int ret;
+
+	ret = xpcs_modify(xpcs, DW_XPCS_MMD_PCS, DW_XPCS_SR_XS_PCS_CTRL2,
+			  DW_XPCS_SR_XS_PCS_CTRL2_TYPE_MASK,
+			  DW_XPCS_SR_XS_PCS_CTRL2_TYPE_10GBASEX);
+	if (ret)
+		return ret;
+
+	return xpcs_set_speed_sel(xpcs, DW_XPCS_CTRL1_SS_1G);
+}
+
+static int xpcs_set_mode_10g(struct dw_xpcs *xpcs)
+{
+	int ret;
+
+	ret = xpcs_modify(xpcs, DW_XPCS_MMD_PCS, DW_XPCS_SR_XS_PCS_CTRL2,
+			  DW_XPCS_SR_XS_PCS_CTRL2_TYPE_MASK,
+			  DW_XPCS_SR_XS_PCS_CTRL2_TYPE_10GBASER);
+	if (ret)
+		return ret;
+
+	return xpcs_set_speed_sel(xpcs, DW_XPCS_CTRL1_SS_10G);
+}
+
+/*
+ * Put the PCS in low-power, wait, then bring it back up.
+ * powered_down is cleared only once the PCS is ready again. If that fails
+ * the PCS stays marked as powered down, and the next xpcs_set_config() powers
+ * it up first.
+ */
+static int xpcs_power_cycle(struct dw_xpcs *xpcs)
+{
+	int val, ret;
+
+	val = xpcs_read(xpcs, DW_XPCS_MMD_PCS, DW_XPCS_SR_XS_PCS_CTRL1);
+	if (val < 0)
+		return val;
+
+	val &= ~DW_XPCS_SR_XS_PCS_CTRL1_RST;
+
+	ret = xpcs_write(xpcs, DW_XPCS_MMD_PCS, DW_XPCS_SR_XS_PCS_CTRL1,
+			 val | DW_XPCS_SR_XS_PCS_CTRL1_LPM);
+	if (ret)
+		return ret;
+	xpcs->powered_down = true;
+
+	mdelay(DW_XPCS_PDOWN_DELAY_MS);
+
+	ret = xpcs_write(xpcs, DW_XPCS_MMD_PCS, DW_XPCS_SR_XS_PCS_CTRL1,
+			 val & ~DW_XPCS_SR_XS_PCS_CTRL1_LPM);
+	if (ret)
+		return ret;
+
+	ret = xpcs_wait_power_up_done(xpcs);
+	if (ret)
+		return ret;
+
+	xpcs->powered_down = false;
+
+	return 0;
+}
+
+/* Wake the PCS from power-down and wait until it is ready. */
+static int xpcs_power_up(struct dw_xpcs *xpcs)
+{
+	int ret;
+
+	ret = xpcs_write(xpcs, DW_XPCS_MMD_PCS, DW_XPCS_SR_XS_PCS_CTRL1, 0);
+	if (ret)
+		return ret;
+
+	ret = xpcs_wait_power_up_done(xpcs);
+	if (ret)
+		return ret;
+
+	xpcs->powered_down = false;
+
+	return 0;
+}
+
+/* Start Clause 37 AN. Completion is reported by xpcs_get_state(). */
+static int xpcs_config_an_c37(struct dw_xpcs *xpcs)
+{
+	int ret;
+
+	/* Clear stale status before AN starts; the poll/result keep it. */
+	ret = xpcs_write(xpcs, DW_XPCS_MMD_VEND2, DW_XPCS_VR_MII_AN_INTR_STS,
+			 0);
+	if (ret)
+		return ret;
+
+	ret = xpcs_modify(xpcs, DW_XPCS_MMD_PCS, DW_XPCS_VR_XS_PCS_DIG_CTRL1,
+			  DW_XPCS_VR_XS_PCS_DIG_CTRL1_CL37_BP,
+			  DW_XPCS_VR_XS_PCS_DIG_CTRL1_CL37_BP);
+	if (ret)
+		return ret;
+
+	ret = xpcs_modify(xpcs, DW_XPCS_MMD_VEND2, DW_XPCS_VR_MII_AN_CTRL,
+			  DW_XPCS_VR_MII_AN_CTRL_PCS_MODE_MASK |
+			  DW_XPCS_VR_MII_AN_CTRL_MII_AN_INTR_EN,
+			  FIELD_PREP(DW_XPCS_VR_MII_AN_CTRL_PCS_MODE_MASK,
+				     DW_XPCS_VR_MII_AN_CTRL_PCS_MODE_1000X) |
+			  DW_XPCS_VR_MII_AN_CTRL_MII_AN_INTR_EN);
+	if (ret)
+		return ret;
+
+	return xpcs_modify(xpcs, DW_XPCS_MMD_VEND2, DW_XPCS_SR_MII_CTRL,
+			   DW_XPCS_SR_MII_CTRL_AN_ENABLE |
+			   DW_XPCS_SR_MII_CTRL_RESTART_AN,
+			   DW_XPCS_SR_MII_CTRL_AN_ENABLE |
+			   DW_XPCS_SR_MII_CTRL_RESTART_AN);
+}
+
+/* Start Clause 73 AN. Completion is reported by xpcs_get_state(). */
+static int xpcs_config_an_c73_10gkr(struct dw_xpcs *xpcs)
+{
+	int ret;
+
+	ret = xpcs_modify(xpcs, DW_XPCS_MMD_PMA_PMD, DW_XPCS_VR_PMA_DIG_CTRL1,
+			  DW_XPCS_VR_PMA_DIG_CTRL1_CL72_AUTO,
+			  DW_XPCS_VR_PMA_DIG_CTRL1_CL72_AUTO);
+	if (ret)
+		return ret;
+
+	ret = xpcs_write(xpcs, DW_XPCS_MMD_AN, DW_XPCS_VR_AN_INTR, 0);
+	if (ret)
+		return ret;
+
+	ret = xpcs_write(xpcs, DW_XPCS_MMD_AN, DW_XPCS_SR_AN_ADV3, 0);
+	if (ret)
+		return ret;
+
+	ret = xpcs_write(xpcs, DW_XPCS_MMD_AN, DW_XPCS_SR_AN_ADV2,
+			 DW_XPCS_SR_AN_ADV2_10GKR);
+	if (ret)
+		return ret;
+
+	ret = xpcs_write(xpcs, DW_XPCS_MMD_AN, DW_XPCS_SR_AN_ADV1,
+			 DW_XPCS_SR_AN_ADV1_SELECTOR);
+	if (ret)
+		return ret;
+
+	return xpcs_modify(xpcs, DW_XPCS_MMD_AN, DW_XPCS_SR_AN_CTRL,
+			   DW_XPCS_SR_AN_CTRL_AN_EN |
+			   DW_XPCS_SR_AN_CTRL_RSTRT_AN,
+			   DW_XPCS_SR_AN_CTRL_AN_EN |
+			   DW_XPCS_SR_AN_CTRL_RSTRT_AN);
+}
+
+/*
+ * Read a latched link bit. The bit stays low after a link drop until it is
+ * read, so read twice and report the second value.
+ */
+static int xpcs_read_link_bit(struct dw_xpcs *xpcs, u8 mmd, u16 reg, u16 mask,
+			      bool *up)
+{
+	int val;
+
+	val = xpcs_read(xpcs, mmd, reg);
+	if (val < 0)
+		return val;
+
+	val = xpcs_read(xpcs, mmd, reg);
+	if (val < 0)
+		return val;
+
+	*up = val & mask;
+
+	return 0;
+}
+
+static int xpcs_kx_link_up(struct dw_xpcs *xpcs, bool *up)
+{
+	return xpcs_read_link_bit(xpcs, DW_XPCS_MMD_VEND2, DW_XPCS_SR_MII_STS,
+				  DW_XPCS_SR_MII_STS_LSTATUS, up);
+}
+
+static int xpcs_10g_link_up(struct dw_xpcs *xpcs, bool *up)
+{
+	return xpcs_read_link_bit(xpcs, DW_XPCS_MMD_PCS,
+				  DW_XPCS_SR_XS_PCS_STS1,
+				  DW_XPCS_SR_XS_PCS_STS1_LSTATUS, up);
+}
+
+static int xpcs_get_link(struct dw_xpcs *xpcs, bool *up)
+{
+	if (xpcs->iface == PHY_INTERFACE_MODE_1000BASEKX)
+		return xpcs_kx_link_up(xpcs, up);
+
+	return xpcs_10g_link_up(xpcs, up);
+}
+
+/*
+ * Report Clause 37 AN completion.
+ */
+static int xpcs_read_an_state_c37(struct dw_xpcs *xpcs,
+				  struct pcs_state *state, bool link)
+{
+	int sts, ret;
+
+	sts = xpcs_read(xpcs, DW_XPCS_MMD_VEND2, DW_XPCS_VR_MII_AN_INTR_STS);
+	if (sts < 0)
+		return sts;
+
+	if (sts & DW_XPCS_VR_MII_AN_INTR_STS_CL37_ANCMPLT) {
+		ret = xpcs_write(xpcs, DW_XPCS_MMD_VEND2,
+				 DW_XPCS_VR_MII_AN_INTR_STS,
+				 sts & ~DW_XPCS_VR_MII_AN_INTR_STS_CL37_ANCMPLT);
+		if (ret)
+			return ret;
+
+		xpcs->an_done = true;
+	} else if (!link) {
+		xpcs->an_done = false;
+	}
+
+	state->an_complete = xpcs->an_done;
+
+	return 0;
+}
+
+/*
+ * Check the base page of the link partner: 0 if it can do 10GBASE-KR
+ * without Next Pages, a negative error otherwise.
+ */
+static int xpcs_check_lp_c73(struct dw_xpcs *xpcs)
+{
+	int adv1, lp1, lp2;
+
+	lp2 = xpcs_read(xpcs, DW_XPCS_MMD_AN, DW_XPCS_SR_AN_LP_ABL2);
+	if (lp2 < 0)
+		return lp2;
+	if (!(lp2 & DW_XPCS_SR_AN_LP_ABL2_10GKR))
+		return -EPROTONOSUPPORT;
+
+	adv1 = xpcs_read(xpcs, DW_XPCS_MMD_AN, DW_XPCS_SR_AN_ADV1);
+	if (adv1 < 0)
+		return adv1;
+
+	lp1 = xpcs_read(xpcs, DW_XPCS_MMD_AN, DW_XPCS_SR_AN_LP_ABL1);
+	if (lp1 < 0)
+		return lp1;
+
+	if ((adv1 & DW_XPCS_SR_AN_ADV1_NP) ||
+	    (lp1 & DW_XPCS_SR_AN_LP_ABL1_NP))
+		return -EOPNOTSUPP;
+
+	return 0;
+}
+
+/*
+ * Clause 73 AN (10GBASE-KR). Returns a negative error if the link
+ * partner cannot do 10GBASE-KR, so a failed negotiation is reported
+ * instead of looking like "not complete yet".
+ */
+static int xpcs_read_an_state_c73(struct dw_xpcs *xpcs,
+				  struct pcs_state *state)
+{
+	int intr, ret;
+
+	intr = xpcs_read(xpcs, DW_XPCS_MMD_AN, DW_XPCS_VR_AN_INTR);
+	if (intr < 0)
+		return intr;
+
+	intr &= DW_XPCS_VR_AN_INTR_ALL;
+	if (intr) {
+		/*
+		 * A received page restarts negotiation, so drop the old result.
+		 * Return register errors before clearing the event so it is
+		 * seen again.
+		 */
+		if (intr & DW_XPCS_VR_AN_INTR_PG_RCV) {
+			ret = xpcs_check_lp_c73(xpcs);
+			if (ret && ret != -EPROTONOSUPPORT &&
+			    ret != -EOPNOTSUPP)
+				return ret;
+
+			xpcs->an_done = false;
+			xpcs->an_err = ret;
+		}
+
+		ret = xpcs_write(xpcs, DW_XPCS_MMD_AN, DW_XPCS_VR_AN_INTR,
+				 ~intr & DW_XPCS_VR_AN_INTR_ALL);
+		if (ret)
+			return ret;
+
+		if (intr & DW_XPCS_VR_AN_INTR_CMPLT)
+			xpcs->an_done = true;
+	}
+
+	if (xpcs->an_err)
+		return xpcs->an_err;
+
+	state->an_complete = xpcs->an_done;
+
+	return 0;
+}
+
+static int xpcs_get_state(struct udevice *dev, struct pcs_state *state)
+{
+	struct dw_xpcs *xpcs = dev_get_priv(dev);
+	int ret = 0;
+	bool link;
+
+	/*
+	 * A powered down or not configured PCS has nothing to report, so
+	 * leave the state cleared.
+	 */
+	if (xpcs->powered_down || xpcs->iface == PHY_INTERFACE_MODE_NA)
+		return 0;
+
+	state->speed_mbps = xpcs->speed_mbps;
+
+	ret = xpcs_get_link(xpcs, &link);
+	if (ret)
+		return ret;
+
+	/* The interface mode tells which negotiation, if any, is in use */
+	switch (xpcs->iface) {
+	case PHY_INTERFACE_MODE_1000BASEKX:
+		ret = xpcs_read_an_state_c37(xpcs, state, link);
+		break;
+	case PHY_INTERFACE_MODE_10GKR:
+		ret = xpcs_read_an_state_c73(xpcs, state);
+		break;
+	default:
+		break;
+	}
+	if (ret)
+		return ret;
+
+	state->link = link;
+
+	return 0;
+}
+
+/*
+ * Check the whole config before touching the hardware, so a bad request
+ * never leaves the PCS half-configured.
+ */
+static int xpcs_validate_cfg(const struct pcs_config *cfg)
+{
+	if (!cfg)
+		return -EINVAL;
+
+	switch (cfg->iface) {
+	case PHY_INTERFACE_MODE_1000BASEKX:
+		if (cfg->neg_mode != PCS_NEG_INBAND)
+			return -EOPNOTSUPP;
+		return 0;
+	case PHY_INTERFACE_MODE_10GBASER:
+		if (cfg->neg_mode != PCS_NEG_NONE)
+			return -EOPNOTSUPP;
+		return 0;
+	case PHY_INTERFACE_MODE_10GKR:
+		if (cfg->neg_mode != PCS_NEG_INBAND)
+			return -EOPNOTSUPP;
+		return 0;
+	default:
+		return -EINVAL;
+	}
+}
+
+/* Mark the PCS as not configured, and drop the latched AN events */
+static void xpcs_clear_state(struct dw_xpcs *xpcs)
+{
+	xpcs->iface = PHY_INTERFACE_MODE_NA;
+	xpcs->speed_mbps = 0;
+	xpcs->an_done = false;
+	xpcs->an_err = 0;
+}
+
+/*
+ * Configure the PCS safely: disable any current AN, program the new mode,
+ * power-cycle to latch it, then re-enable AN if the mode requires it.
+ */
+static int xpcs_set_config(struct udevice *dev, const struct pcs_config *cfg)
+{
+	struct dw_xpcs *xpcs = dev_get_priv(dev);
+	int ret;
+
+	ret = xpcs_validate_cfg(cfg);
+	if (ret)
+		return ret;
+
+	dev_dbg(xpcs->dev, "configure %s, neg mode %d\n",
+		phy_string_for_interface(cfg->iface), cfg->neg_mode);
+
+	if (xpcs->powered_down) {
+		ret = xpcs_power_up(xpcs);
+		if (ret)
+			return ret;
+	}
+
+	xpcs_clear_state(xpcs);
+
+	ret = xpcs_an_stop(xpcs);
+	if (ret)
+		return ret;
+
+	if (cfg->iface == PHY_INTERFACE_MODE_1000BASEKX)
+		ret = xpcs_set_mode_1g_kx(xpcs);
+	else
+		ret = xpcs_set_mode_10g(xpcs);
+	if (ret)
+		return ret;
+
+	ret = xpcs_power_cycle(xpcs);
+	if (ret)
+		return ret;
+
+	switch (cfg->iface) {
+	case PHY_INTERFACE_MODE_1000BASEKX:
+		ret = xpcs_config_an_c37(xpcs);
+		break;
+	case PHY_INTERFACE_MODE_10GKR:
+		ret = xpcs_config_an_c73_10gkr(xpcs);
+		break;
+	default:
+		/* 10GBASE-R: fixed speed, AN stays off */
+		ret = 0;
+		break;
+	}
+	if (ret)
+		return ret;
+
+	xpcs->iface = cfg->iface;
+	xpcs->speed_mbps = cfg->iface == PHY_INTERFACE_MODE_1000BASEKX ?
+			   DW_XPCS_SPEED_1G : DW_XPCS_SPEED_10G;
+
+	return 0;
+}
+
+/*
+ * Stop AN and put the PCS in low-power.
+ */
+static int xpcs_disable(struct udevice *dev)
+{
+	struct dw_xpcs *xpcs = dev_get_priv(dev);
+	int ctrl1, ret;
+
+	if (xpcs->powered_down)
+		return 0;
+
+	ret = xpcs_an_stop(xpcs);
+	if (ret)
+		return ret;
+
+	xpcs_clear_state(xpcs);
+
+	ctrl1 = xpcs_read(xpcs, DW_XPCS_MMD_PCS, DW_XPCS_SR_XS_PCS_CTRL1);
+	if (ctrl1 < 0)
+		return ctrl1;
+
+	ctrl1 &= ~DW_XPCS_SR_XS_PCS_CTRL1_RST;
+	ret = xpcs_write(xpcs, DW_XPCS_MMD_PCS, DW_XPCS_SR_XS_PCS_CTRL1,
+			 ctrl1 | DW_XPCS_SR_XS_PCS_CTRL1_LPM);
+	if (ret)
+		return ret;
+	xpcs->powered_down = true;
+
+	mdelay(DW_XPCS_PDOWN_DELAY_MS);
+
+	return 0;
+}
+
+static int xpcs_of_to_plat(struct udevice *dev)
+{
+	fdt_size_t size;
+	u32 io_width;
+
+	if (dev_read_addr_size_name(dev, "indirect", &size) ==
+	    FDT_ADDR_T_NONE) {
+		dev_err(dev, "missing reg, or reg-names is not \"indirect\"\n");
+		return -EINVAL;
+	}
+
+	if (size < DW_XPCS_MIN_REG_SZ) {
+		dev_err(dev, "reg window too small (%#llx)\n",
+			(unsigned long long)size);
+		return -EINVAL;
+	}
+
+	io_width = dev_read_u32_default(dev, "reg-io-width",
+					DW_XPCS_REG_IO_WIDTH_DEFAULT);
+	if (io_width != DW_XPCS_REG_IO_WIDTH) {
+		dev_err(dev, "unsupported reg-io-width %u (need %u)\n",
+			io_width, DW_XPCS_REG_IO_WIDTH);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+static int xpcs_get_dev_id(struct dw_xpcs *xpcs, u8 mmd, u32 *id)
+{
+	int id1, id2;
+
+	id1 = xpcs_read(xpcs, mmd, DW_XPCS_DEV_ID1);
+	if (id1 < 0)
+		return id1;
+
+	id2 = xpcs_read(xpcs, mmd, DW_XPCS_DEV_ID2);
+	if (id2 < 0)
+		return id2;
+
+	*id = ((u32)id1 << DW_XPCS_DEV_ID1_SHIFT) | id2;
+
+	return 0;
+}
+
+/*
+ * The device ID of the PCS MMD holds the OUI configured by the SoC
+ * integrator, so it is not the same on every SoC. Read it and log it.
+ */
+static int xpcs_read_dev_id(struct dw_xpcs *xpcs)
+{
+	int ret;
+	u32 id;
+
+	ret = xpcs_get_dev_id(xpcs, DW_XPCS_MMD_PCS, &id);
+	if (ret) {
+		dev_err(xpcs->dev, "failed to read XPCS device ID (%d)\n", ret);
+		return ret;
+	}
+
+	dev_dbg(xpcs->dev, "XPCS device ID %#010x\n", id);
+
+	return 0;
+}
+
+static int xpcs_probe(struct udevice *dev)
+{
+	struct dw_xpcs *xpcs = dev_get_priv(dev);
+	int ret;
+
+	xpcs->base = dev_remap_addr_name(dev, "indirect");
+	if (!xpcs->base) {
+		dev_err(dev, "failed to map XPCS register window\n");
+		return -ENOMEM;
+	}
+
+	xpcs->dev = dev;
+	xpcs->cur_page = DW_XPCS_PAGE_INVALID;
+	xpcs_clear_state(xpcs);
+
+	/* PCS ready check */
+	ret = xpcs_wait_reset_done(xpcs);
+	if (ret) {
+		dev_err(dev, "XPCS did not come out of reset\n");
+		return ret;
+	}
+
+	ret = xpcs_read_dev_id(xpcs);
+	if (ret)
+		return ret;
+
+	dev_dbg(dev, "XPCS present at %p; awaiting MAC-driven speed config\n",
+		xpcs->base);
+
+	return 0;
+}
+
+static const struct pcs_ops xpcs_ops = {
+	.set_config	= xpcs_set_config,
+	.get_state	= xpcs_get_state,
+	.disable	= xpcs_disable,
+};
+
+static const struct udevice_id xpcs_ids[] = {
+	{ .compatible = "snps,dw-xpcs" },
+	{ }
+};
+
+U_BOOT_DRIVER(snps_dw_xpcs) = {
+	.name		= "snps_dw_xpcs",
+	.id		= UCLASS_PCS,
+	.of_match	= xpcs_ids,
+	.of_to_plat	= xpcs_of_to_plat,
+	.probe		= xpcs_probe,
+	.ops		= &xpcs_ops,
+	.priv_auto	= sizeof(struct dw_xpcs),
+};

-- 
2.43.0

