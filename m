Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E94FF606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 05:45:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jvHYuqtt;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=k4bCEq8G
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C41AC4062A;
	Tue, 15 Dec 2026 05:45:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G7pzuepHc5Uk; Tue, 15 Dec 2026 05:45:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CF1D64066F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797313542;
	b=mSH/qoV0BhkAit5ZrMoUBI+1IHib/keFLWigbGwu1qeQhJfehsWje2sfSpDgsOk2xsHt
	 /Yhz4vNzAEiwYWj5IUxAUqwqA3S78P4CUmzdygBVdNN07sgVtkHcOFavv1sdbJf7DXooV
	 YArex7lwDHyn5y5BhSVu8ZK3hiqNefyZO5N8o5UqhNGvN2He65JRzB+2rq8CxDoLT0VEf
	 6P0J9pSMN7hNTuS/U5odW8QX7slKZzXwXKSX+0WKv8c4Lk7RbNabPSCJtQHbq2Rjs2WIJ
	 7oW8X4Yw/F6hcnfuwMwxU+sszY/gfQaxf3yycGu87dVCTQE1eAG2ry5AJuphstJPZiA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797313542;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=wTg94CyvLrI40RtzXVuhzhilSXIfJYV8LK7MYnr1Nfc=;
	b=hVC7TrCol48WqDhPRalgSIv/YZm0d8AqijuUfZ+SojG6kHjsRu3SpR7V0kHo8T9sZ1mJ
	 ZHTuQYahvJW6tFOdaMdE9RAAESVngDXESNAhwy7+7bGpDPdrfDktEpdTpM/XOzQ9KTA7N
	 O+6sMLn8yb3e+2d/1jMZDOvq35l/xRnZNO3j8JrTG0MVnE7sIJqLr2hC1GiXu8hzL+Rf/
	 uAXPC4+sy+TfQe9EhzjnLM4TJg9TP+rk6XIQb0ewkRwkziVx+krIEq6KPZtmWmMGejx8z
	 u0oEPWai/r24HiRSDQBFdx3nwhFH+UbrWZHi3MPWtVl1pyur/SeGew5QA6rDRi7raWQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797313541;
	bh=wTg94CyvLrI40RtzXVuhzhilSXIfJYV8LK7MYnr1Nfc=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jvHYuqtt2zkTLqTn4N5BVyWaua16TCr69Nyh9DkxvCbzBIbLNJwxhrZ6WEBThn8t4
	 LmYg12aUHIxVXuv86qamQK6pm2PdIUV1QLEGxegy0MULdABWV8RIBSFjLPMPFzuhUp
	 NPTbfnZT1W1ooYB8rDQTGVmaTb3RV7FnDk7UkXudmNtZLHRcndditcjT1hizoRoejJ
	 E//ud6N1+nw5/ZQOx4td2gXYZNpfCMuzvgw0F1i52QuLspMdWG1EAnes/L5iDQ8hD6
	 dtY3YDEez865ALMdDYKZtMbLIpz92iEOAnwCsbteTK7vkWNigoHnI718i9xzpT99bq
	 F7A4pl9Af4+MA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CF1D64066F;
	Tue, 15 Dec 2026 05:45:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9C5D625C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 05:45:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 82F386079F
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 05:45:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cf2kE01EJVYT for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 05:45:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A1B1F606D0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=67.231.148.174
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=67.231.148.174;
 helo=mx0a-0016f401.pphosted.com;
 envelope-from=prvs=3809abfed6=akashn@marvell.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=marvell.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com
 header.a=rsa-sha256 header.s=pfpt0220 header.b=k4bCEq8G
Received: from mx0a-0016f401.pphosted.com (mx0a-0016f401.pphosted.com
 [67.231.148.174])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A1B1F606D0
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 05:45:34 +0000 (UTC)
Received: from pps.filterd (m0431384.ppops.net [127.0.0.1])
 by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF3Ik413140343; Mon, 14 Dec 2026 21:45:21 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pfpt0220; bh=w
 Tg94CyvLrI40RtzXVuhzhilSXIfJYV8LK7MYnr1Nfc=; b=k4bCEq8Ge2snp359I
 RyqP0ZYr48QxyA//MSvlKsdlvWTiJZ142wzY+MmvNztT0FAp61w64sOWzmHIlGus
 Okv4E+LmKO+fiH/MSqZod+NnxMsAg/58bKx/Rx+KX4jyQ1BkNIe2IoBbtAfLzAvC
 ZlT0JAKJZDQHmVawz3Wqs6LOrg15ThasHD+XsPEAe4NdHTtw5zbxDg/7MOZdm0sE
 q68CaOTlwcE7cxewBfR8+fJlgTA8XYZHrXDhBRtpIqOldDHMaWbPFrF7Ho4c1N/T
 2DK+h4CJOAulFBqkEtH3XSecRN3MaMT/XKengD/JxjIe3jM2XeDKND7UWlnbdSzy
 f5ycQ==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
 by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jjs9cskbc-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 14 Dec 2026 21:45:21 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Mon, 14 Dec 2026 21:45:20 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Mon, 14 Dec 2026 21:45:20 -0800
Received: from [127.0.1.1] (unknown [10.29.36.146])
 by maili.marvell.com (Postfix) with ESMTP id E39433F709A;
 Mon, 14 Dec 2026 21:45:15 -0800 (PST)
From: Akash Nair <akashn@marvell.com>
Date: Tue, 15 Dec 2026 05:45:09 +0000
Subject: [PATCH v2 1/4] net: pcs: Add PCS uclass and generic interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261215-pcs_mac_glue-v2-1-45e91f62aafc@marvell.com>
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
X-Authority-Analysis: v=2.4 cv=SroFe/O0 c=1 sm=1 tr=0 ts=6b20d3f1 cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=l0iWHRpgs5sLHlkKQ1IR:22 a=TtqV-g6YmW1Jfm2GSLaY:22 a=M5GUcnROAAAA:8
 a=oVNLYebGmMRBCZN9qNMA:9 a=WrJsiby0Ah_psc6T:21 a=QEXdDO2ut3YA:10
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-GUID: wnvcyO6FueZyM9xNUHl-3j1aCag6GtT4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyMiBTYWx0ZWRfX//zVhJ0rwBJJ
 V71dTvOaE74GPJp0Q1PICETgaK40SfBBY6x92W8z1xtiycX37586DT98vkjpgSIphaJNFog48ML
 xQjQjsdGTgrr6vg37UMoj9QZRpHYLI0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyMiBTYWx0ZWRfX2Z8az5bnoF+H
 pK/yD4LrT0SUsG6jzAoa0PxUV3Hi83kKKw23GaVZv6Axl2QeCt6P9CVlanYzPASsXh/Sqr5alIC
 YnXS5e7MbLafQR/RGrYGMd4xUahHinE1CZgyerPvPA3/ejxIYNG9/ELM87tY5MBDxXXSRz18RpU
 qhKCaZV6TUiB4IQPr3UpXqnF8pxBJ2syAzqmtqcyKpSXbfCVLhKdvSbFVzL78ICbGFaVzHAHN7o
 27wvUFvUuYoiwdvxZuVYSrxS1iD1eSFUArbGbykqkhSvuIp0Mzd6LRaUCsx5SAAR1ssiovCJcng
 xUD6gdxM0HrdSc/wmVRc2kfE+qM7iXCU0mUjH5Wdy4sSBS5PWkcFk7lUV6iPKgwbIDaLGdFUQZn
 XioHM8eM63kCCFNDc9karyRhOSjteCyvGhLtKBTSYLILUDJIaXz0sn+uaOZJcr7Kjj/63N1k7v6
 cZTzq8zqCX502OU3ksQ==
X-Proofpoint-ORIG-GUID: wnvcyO6FueZyM9xNUHl-3j1aCag6GtT4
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add UCLASS_PCS and include/pcs.h, a generic interface for Ethernet PCS
(Physical Coding Sublayer) devices. A PCS driver provides a struct
pcs_ops, and a MAC driver calls it through the pcs_set_config(),
pcs_get_state() and pcs_disable() wrappers:

- set_config selects the interface mode and the negotiation mode
  (none, in-band or out-of-band)
- get_state reports link, auto-negotiation status and speed
- disable stops auto-negotiation and powers the PCS down

The MAC driver finds the PCS by phandle. The uclass is enabled with
CONFIG_PCS.

Add a sandbox PCS driver and dm tests that exercise the uclass
interface. The sandbox driver does not emulate any hardware. The test
devices are in test.dts, and CONFIG_PCS and CONFIG_PCS_SANDBOX are
enabled in sandbox_defconfig.

Add documentation of the uclass and of its API.

Signed-off-by: Akash Nair <akashn@marvell.com>
---
Changes in v2:
- Mention the documentation and the sandbox changes in the message
---
 arch/sandbox/dts/test.dts          |   8 ++
 configs/sandbox_defconfig          |   2 +
 doc/api/index.rst                  |   1 +
 doc/api/pcs.rst                    |  11 ++
 doc/develop/driver-model/index.rst |   1 +
 doc/develop/driver-model/pcs.rst   | 225 +++++++++++++++++++++++++++++++++++++
 drivers/net/Kconfig                |   1 +
 drivers/net/Makefile               |   1 +
 drivers/net/pcs/Kconfig            |  21 ++++
 drivers/net/pcs/Makefile           |   7 ++
 drivers/net/pcs/pcs-sandbox.c      |  91 +++++++++++++++
 drivers/net/pcs/pcs-uclass.c       |  53 +++++++++
 include/dm/uclass-id.h             |   1 +
 include/pcs.h                      | 137 ++++++++++++++++++++++
 test/dm/Makefile                   |   1 +
 test/dm/pcs.c                      | 133 ++++++++++++++++++++++
 16 files changed, 694 insertions(+)

diff --git a/arch/sandbox/dts/test.dts b/arch/sandbox/dts/test.dts
index 4e4bc871be0..48e5efab537 100644
--- a/arch/sandbox/dts/test.dts
+++ b/arch/sandbox/dts/test.dts
@@ -474,6 +474,14 @@
 		compatible = "sandbox,multimatch-test";
 	};
 
+	pcs-ops {
+		compatible = "sandbox,pcs";
+	};
+
+	pcs-noops {
+		compatible = "sandbox,pcs-noops";
+	};
+
 	phy_provider0: gen_phy@0 {
 		compatible = "sandbox,phy";
 		#phy-cells = <1>;
diff --git a/configs/sandbox_defconfig b/configs/sandbox_defconfig
index 626daa3f624..0485719827c 100644
--- a/configs/sandbox_defconfig
+++ b/configs/sandbox_defconfig
@@ -294,6 +294,8 @@ CONFIG_UBI_BLOCK=y
 CONFIG_NVMXIP_QSPI=y
 CONFIG_MULTIPLEXER=y
 CONFIG_MUX_MMIO=y
+CONFIG_PCS=y
+CONFIG_PCS_SANDBOX=y
 CONFIG_NVME_PCI=y
 CONFIG_PCI_REGION_MULTI_ENTRY=y
 CONFIG_PCI_FTPCI100=y
diff --git a/doc/api/index.rst b/doc/api/index.rst
index 9a70597c35d..04876e784fb 100644
--- a/doc/api/index.rst
+++ b/doc/api/index.rst
@@ -22,6 +22,7 @@ U-Boot API documentation
    logging
    nvmem
    part
+   pcs
    pinctrl
    rng
    sandbox
diff --git a/doc/api/pcs.rst b/doc/api/pcs.rst
new file mode 100644
index 00000000000..656024077f0
--- /dev/null
+++ b/doc/api/pcs.rst
@@ -0,0 +1,11 @@
+.. SPDX-License-Identifier: GPL-2.0+
+.. Copyright (C) 2026 Marvell International Ltd.
+
+PCS
+===
+
+.. kernel-doc:: include/pcs.h
+   :doc: Overview
+
+.. kernel-doc:: include/pcs.h
+   :internal:
diff --git a/doc/develop/driver-model/index.rst b/doc/develop/driver-model/index.rst
index 8e12bbd9366..be267ede9e7 100644
--- a/doc/develop/driver-model/index.rst
+++ b/doc/develop/driver-model/index.rst
@@ -23,6 +23,7 @@ subsystems
    nvmxip
    of-plat
    pci-info
+   pcs
    pmic-framework
    remoteproc-framework
    serial-howto
diff --git a/doc/develop/driver-model/pcs.rst b/doc/develop/driver-model/pcs.rst
new file mode 100644
index 00000000000..cc7428c42dd
--- /dev/null
+++ b/doc/develop/driver-model/pcs.rst
@@ -0,0 +1,225 @@
+.. SPDX-License-Identifier: GPL-2.0+
+.. Copyright (C) 2026 Marvell International Ltd.
+
+Ethernet PCS Driver Guide
+=========================
+
+This guide describes the PCS uclass (``UCLASS_PCS``). It explains how a MAC
+driver uses a PCS and how to write a PCS driver. The reference for every
+function and structure is in :doc:`/api/pcs`. The Synopsys DesignWare XPCS
+driver is the first driver of the uclass.
+
+Overview
+--------
+
+A PCS (Physical Coding Sublayer) sits between an Ethernet MAC and the SerDes
+(PMA) that drives the link. For some interface modes the PCS also negotiates
+with the link partner, for example with Clause 37 or Clause 73
+auto-negotiation. Without a common interface every MAC driver has to program
+its PCS itself. The PCS uclass gives the MAC driver one interface to every
+PCS driver::
+
+    +--------------------+
+    | MAC driver         |
+    +---------+----------+
+              | pcs_set_config(), pcs_get_state(), pcs_disable()
+    +---------v----------+
+    | PCS uclass         |  include/pcs.h, drivers/net/pcs/pcs-uclass.c
+    +---------+----------+
+              | struct pcs_ops
+    +---------v----------+
+    | PCS driver         |  for example the Synopsys DW XPCS
+    +---------+----------+
+              |
+    +---------v----------+       +--------------+
+    | PMA / SerDes       |<----->| link partner |
+    +--------------------+       +--------------+
+
+Enabling
+--------
+
+``CONFIG_PCS`` builds the uclass and depends on ``CONFIG_DM``. Every PCS
+driver has its own symbol that depends on ``CONFIG_PCS``, for example
+``CONFIG_PCS_XPCS``. A MAC driver that uses the uclass must make sure
+``CONFIG_PCS`` is enabled, with ``select PCS`` or ``depends on PCS`` in its
+Kconfig entry.
+
+The interface
+-------------
+
+A PCS driver provides a ``struct pcs_ops`` with three operations. The MAC
+driver calls them through the wrappers declared in ``include/pcs.h``. A
+wrapper returns ``-ENOSYS`` if the driver does not provide the operation.
+
+``pcs_set_config()``
+    Select the interface mode and the negotiation mode, described by
+    ``struct pcs_config``. The PCS starts auto-negotiation if the mode uses
+    it. It can be called again later, including after ``pcs_disable()``. If
+    the driver rejects the request as invalid or unsupported, the PCS is left
+    as it was. If the driver fails after it started to program the PCS, the
+    PCS is left unconfigured.
+
+``pcs_get_state()``
+    Read the link status, the auto-negotiation status and the speed into a
+    ``struct pcs_state``. The uclass clears the structure before it calls the
+    driver.
+
+``pcs_disable()``
+    Stop auto-negotiation and power the PCS down. Calling it again has no
+    effect.
+
+Interface mode and negotiation mode
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+``struct pcs_config`` has two members. ``iface`` is the interface mode to run,
+as a ``phy_interface_t``. It selects the PCS mode, and the speed follows from
+it. ``neg_mode`` says how the PCS negotiates with its link partner:
+
+``PCS_NEG_NONE``
+    No negotiation. The mode and the speed are fixed.
+
+``PCS_NEG_INBAND``
+    The PCS negotiates with the link partner itself, over the link.
+
+``PCS_NEG_OUTBAND``
+    Negotiation is done somewhere else, for example by an external PHY, and
+    the PCS does not take part in it.
+
+A driver supports only some combinations of the two. The convention used by
+the XPCS driver is to reject a negotiation mode that the PCS cannot use with
+the requested interface mode with ``-EOPNOTSUPP``, and an interface mode that
+it does not support, or a NULL config, with ``-EINVAL``.
+
+Reading the state
+~~~~~~~~~~~~~~~~~
+
+``struct pcs_state`` has three members:
+
+``link``
+    The link is up.
+
+``an_complete``
+    Auto-negotiation has completed. It is always false if the mode has no
+    auto-negotiation, and it does not mean that the link is up.
+
+``speed_mbps``
+    The speed of the configured mode, or 0. It is set as soon as the PCS is
+    configured, not when the link comes up, so a non-zero value does not mean
+    that the link is up.
+
+A PCS that is not configured, or is powered down, reports all three as 0. A
+negative return value from ``pcs_get_state()`` is an error, for example a
+failed auto-negotiation. In that case ``link`` and ``an_complete`` are not
+valid.
+
+``pcs_get_state()`` does not block. It reads the status once and returns, and
+it does not use the event, cyclic or ``schedule()`` interfaces. The caller
+decides how often to call it, normally from the link wait loop of the MAC
+driver. The only waits in a PCS driver are the bounded ones in probe and
+``pcs_set_config()``.
+
+Using a PCS from a MAC driver
+-----------------------------
+
+Preconditions
+~~~~~~~~~~~~~
+
+The PCS uclass does not initialise the SerDes (PMA), and a PCS driver does not
+have to enable the clocks of the PCS. The SerDes and the clocks must be ready
+before ``pcs_set_config()`` is called. This is the responsibility of the
+platform, not of the PCS driver, and the driver does not check it.
+
+* The SerDes is initialised before U-Boot configures the PCS. How this is done
+  depends on the platform. On a platform where an earlier boot stage such as
+  TF-A initialises the SerDes, it is already running when U-Boot starts, and
+  nothing needs to be done in U-Boot.
+* The clocks of the PCS must be running when the PCS driver probes. The XPCS
+  driver does not enable them.
+
+Bring-up sequence
+~~~~~~~~~~~~~~~~~
+
+The MAC driver finds the PCS by phandle, configures it, polls its state from
+the link wait loop and disables it when the link is not needed any more:
+
+.. code-block:: c
+
+	struct pcs_config cfg = {
+		.iface = PHY_INTERFACE_MODE_10GKR,
+		.neg_mode = PCS_NEG_INBAND,
+	};
+	struct pcs_state state;
+	struct udevice *pcs;
+	int ret;
+
+	ret = uclass_get_device_by_phandle(UCLASS_PCS, dev, "pcs-handle", &pcs);
+	if (ret)
+		return ret;
+
+	ret = pcs_set_config(pcs, &cfg);
+	if (ret)
+		return ret;
+
+	/* Call this from the link wait loop, until a timeout of your choice */
+	ret = pcs_get_state(pcs, &state);
+	if (ret)
+		return ret;		/* for example, negotiation failed */
+	if (state.link)
+		printf("link up, %d Mbps\n", state.speed_mbps);
+
+	/* When the link is not needed any more */
+	pcs_disable(pcs);
+
+In this example ``pcs-handle`` is the property of the MAC node that holds the
+phandle of the PCS node:
+
+.. code-block:: none
+
+	mac@1000 {
+		...
+		pcs-handle = <&pcs0>;
+	};
+
+Writing a PCS driver
+--------------------
+
+A PCS driver is a driver model driver of ``UCLASS_PCS`` that provides a
+``struct pcs_ops``:
+
+.. code-block:: c
+
+	static const struct pcs_ops foo_pcs_ops = {
+		.set_config	= foo_pcs_set_config,
+		.get_state	= foo_pcs_get_state,
+		.disable	= foo_pcs_disable,
+	};
+
+	static const struct udevice_id foo_pcs_ids[] = {
+		{ .compatible = "vendor,foo-pcs" },
+		{ }
+	};
+
+	U_BOOT_DRIVER(foo_pcs) = {
+		.name		= "foo_pcs",
+		.id		= UCLASS_PCS,
+		.of_match	= foo_pcs_ids,
+		.of_to_plat	= foo_pcs_of_to_plat,
+		.probe		= foo_pcs_probe,
+		.ops		= &foo_pcs_ops,
+		.priv_auto	= sizeof(struct foo_pcs),
+	};
+
+The XPCS driver in ``drivers/net/pcs/pcs-xpcs.c`` follows these rules, and a
+new driver should do the same:
+
+* ``probe()`` maps the registers and checks that the device is present. It
+  does not choose an interface mode. The MAC driver does that through
+  ``pcs_set_config()``.
+* ``pcs_set_config()`` checks the whole request before it touches the
+  hardware, so a bad request does not leave the PCS half configured.
+* ``pcs_get_state()`` does not block and does not sleep.
+* ``pcs_disable()`` can be called more than once.
+* Every wait is bounded by a timeout.
+
+Any of the three operations can be left out. The uclass then returns
+``-ENOSYS`` for it.
diff --git a/drivers/net/Kconfig b/drivers/net/Kconfig
index 58a0828a18c..82420d6d3cc 100644
--- a/drivers/net/Kconfig
+++ b/drivers/net/Kconfig
@@ -1150,6 +1150,7 @@ config MDIO_MUX_MESON_GXL
 	  This driver is used for the MDIO mux found on the Amlogic GXL & compatible
 	  SoCs.
 
+source "drivers/net/pcs/Kconfig"
 source "drivers/net/phy/Kconfig"
 source "drivers/net/pfe_eth/Kconfig"
 source "drivers/net/fsl-mc/Kconfig"
diff --git a/drivers/net/Makefile b/drivers/net/Makefile
index b4076206e34..7bc529375ef 100644
--- a/drivers/net/Makefile
+++ b/drivers/net/Makefile
@@ -99,6 +99,7 @@ obj-$(CONFIG_OCTEONTX2_CGX_INTF) += octeontx2/cgx_intf.o
 obj-$(CONFIG_OCTEONTX_SMI) += octeontx/smi.o
 obj-$(CONFIG_PCH_GBE) += pch_gbe.o
 obj-$(CONFIG_PCNET) += pcnet.o
+obj-$(CONFIG_PCS) += pcs/
 obj-$(CONFIG_PIC32_ETH) += pic32_mdio.o pic32_eth.o
 obj-$(CONFIG_RENESAS_ETHER_SWITCH) += rswitch.o
 obj-$(CONFIG_RENESAS_RAVB) += ravb.o
diff --git a/drivers/net/pcs/Kconfig b/drivers/net/pcs/Kconfig
new file mode 100644
index 00000000000..5c8aad4d445
--- /dev/null
+++ b/drivers/net/pcs/Kconfig
@@ -0,0 +1,21 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Copyright (C) 2026 Marvell International Ltd.
+#
+
+config PCS
+	bool "Ethernet PCS support"
+	depends on DM
+	help
+	  Enable the PCS uclass, a generic interface to configure an Ethernet
+	  PCS and read back its link and auto-negotiation state. MAC drivers
+	  use it through <pcs.h>.
+
+	  Enable this if a MAC driver on the board needs a PCS driver.
+
+config PCS_SANDBOX
+	bool "Sandbox PCS driver"
+	depends on SANDBOX && PCS
+	help
+	  Enable a dummy PCS driver for sandbox. It is used only by the
+	  unit tests of the PCS uclass.
diff --git a/drivers/net/pcs/Makefile b/drivers/net/pcs/Makefile
new file mode 100644
index 00000000000..dcc2bd7430c
--- /dev/null
+++ b/drivers/net/pcs/Makefile
@@ -0,0 +1,7 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Copyright (C) 2026 Marvell International Ltd.
+#
+
+obj-$(CONFIG_PCS) += pcs-uclass.o
+obj-$(CONFIG_PCS_SANDBOX) += pcs-sandbox.o
diff --git a/drivers/net/pcs/pcs-sandbox.c b/drivers/net/pcs/pcs-sandbox.c
new file mode 100644
index 00000000000..58134c0f82f
--- /dev/null
+++ b/drivers/net/pcs/pcs-sandbox.c
@@ -0,0 +1,91 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2026 Marvell International Ltd.
+ *
+ * Sandbox PCS driver, used to test the PCS uclass. It does not emulate any
+ * hardware. It records the last configuration and reports it back.
+ */
+
+#include <dm.h>
+#include <errno.h>
+#include <pcs.h>
+
+/**
+ * struct sandbox_pcs_priv - state of the sandbox PCS
+ * @configured: pcs_set_config() succeeded and pcs_disable() was not called
+ * @cfg: configuration of the last successful pcs_set_config()
+ */
+struct sandbox_pcs_priv {
+	bool configured;
+	struct pcs_config cfg;
+};
+
+static int sandbox_pcs_set_config(struct udevice *dev,
+				  const struct pcs_config *cfg)
+{
+	struct sandbox_pcs_priv *priv = dev_get_priv(dev);
+
+	/* The one request that is rejected, to test error pass-through */
+	if (cfg->iface == PHY_INTERFACE_MODE_NA)
+		return -EINVAL;
+
+	priv->cfg = *cfg;
+	priv->configured = true;
+
+	return 0;
+}
+
+static int sandbox_pcs_get_state(struct udevice *dev, struct pcs_state *state)
+{
+	struct sandbox_pcs_priv *priv = dev_get_priv(dev);
+
+	if (!priv->configured)
+		return 0;	/* all fields stay 0 */
+
+	state->link = true;
+	state->an_complete = priv->cfg.neg_mode == PCS_NEG_INBAND;
+	state->speed_mbps = priv->cfg.iface == PHY_INTERFACE_MODE_10GBASER ?
+			    10000 : 1000;
+
+	return 0;
+}
+
+static int sandbox_pcs_disable(struct udevice *dev)
+{
+	struct sandbox_pcs_priv *priv = dev_get_priv(dev);
+
+	priv->configured = false;
+
+	return 0;
+}
+
+static const struct pcs_ops sandbox_pcs_ops = {
+	.set_config	= sandbox_pcs_set_config,
+	.get_state	= sandbox_pcs_get_state,
+	.disable	= sandbox_pcs_disable,
+};
+
+static const struct udevice_id sandbox_pcs_ids[] = {
+	{ .compatible = "sandbox,pcs" },
+	{ }
+};
+
+U_BOOT_DRIVER(sandbox_pcs) = {
+	.name		= "sandbox_pcs",
+	.id		= UCLASS_PCS,
+	.of_match	= sandbox_pcs_ids,
+	.ops		= &sandbox_pcs_ops,
+	.priv_auto	= sizeof(struct sandbox_pcs_priv),
+};
+
+/* A PCS without any ops, to test that the uclass returns -ENOSYS */
+static const struct udevice_id sandbox_pcs_noops_ids[] = {
+	{ .compatible = "sandbox,pcs-noops" },
+	{ }
+};
+
+U_BOOT_DRIVER(sandbox_pcs_noops) = {
+	.name		= "sandbox_pcs_noops",
+	.id		= UCLASS_PCS,
+	.of_match	= sandbox_pcs_noops_ids,
+};
diff --git a/drivers/net/pcs/pcs-uclass.c b/drivers/net/pcs/pcs-uclass.c
new file mode 100644
index 00000000000..04c06eae1db
--- /dev/null
+++ b/drivers/net/pcs/pcs-uclass.c
@@ -0,0 +1,53 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2026 Marvell International Ltd.
+ *
+ * Ethernet PCS (Physical Coding Sublayer) uclass
+ */
+
+#define LOG_CATEGORY UCLASS_PCS
+
+#include <dm.h>
+#include <errno.h>
+#include <pcs.h>
+
+#define pcs_get_ops(dev)	((struct pcs_ops *)(dev)->driver->ops)
+
+int pcs_set_config(struct udevice *dev, const struct pcs_config *cfg)
+{
+	const struct pcs_ops *ops = pcs_get_ops(dev);
+
+	if (!ops || !ops->set_config)
+		return -ENOSYS;
+
+	return ops->set_config(dev, cfg);
+}
+
+int pcs_get_state(struct udevice *dev, struct pcs_state *state)
+{
+	const struct pcs_ops *ops = pcs_get_ops(dev);
+
+	state->link = false;
+	state->an_complete = false;
+	state->speed_mbps = 0;
+
+	if (!ops || !ops->get_state)
+		return -ENOSYS;
+
+	return ops->get_state(dev, state);
+}
+
+int pcs_disable(struct udevice *dev)
+{
+	const struct pcs_ops *ops = pcs_get_ops(dev);
+
+	if (!ops || !ops->disable)
+		return -ENOSYS;
+
+	return ops->disable(dev);
+}
+
+UCLASS_DRIVER(pcs) = {
+	.id	= UCLASS_PCS,
+	.name	= "pcs",
+};
diff --git a/include/dm/uclass-id.h b/include/dm/uclass-id.h
index f6f1c378c2e..9ba2e748ef6 100644
--- a/include/dm/uclass-id.h
+++ b/include/dm/uclass-id.h
@@ -114,6 +114,7 @@ enum uclass_id {
 	UCLASS_PCI,		/* PCI bus */
 	UCLASS_PCI_EP,		/* PCI endpoint device */
 	UCLASS_PCI_GENERIC,	/* Generic PCI bus device */
+	UCLASS_PCS,		/* Ethernet PCS */
 	UCLASS_PHY,		/* Physical Layer (PHY) device */
 	UCLASS_PINCONFIG,	/* Pin configuration node device */
 	UCLASS_PINCTRL,		/* Pinctrl (pin muxing/configuration) device */
diff --git a/include/pcs.h b/include/pcs.h
new file mode 100644
index 00000000000..8c16435f435
--- /dev/null
+++ b/include/pcs.h
@@ -0,0 +1,137 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Copyright (C) 2026 Marvell International Ltd.
+ *
+ * Generic interface of an Ethernet PCS (Physical Coding Sublayer) device
+ */
+
+#ifndef __PCS_H
+#define __PCS_H
+
+#include <phy_interface.h>
+#include <linux/types.h>
+
+/**
+ * DOC: Overview
+ *
+ * An Ethernet PCS (Physical Coding Sublayer) sits between a MAC and the
+ * SerDes (PMA) that drives the link. For some interface modes it also
+ * negotiates with the link partner. The PCS uclass gives a MAC driver one
+ * interface to every PCS driver, so the MAC driver does not depend on the
+ * PCS IP that is used.
+ *
+ * A PCS driver is a ``UCLASS_PCS`` device and provides a &struct pcs_ops.
+ * The MAC driver finds the PCS by phandle, then uses pcs_set_config() to
+ * select the interface mode and negotiation mode, pcs_get_state() to read
+ * back the link, auto-negotiation and speed, and pcs_disable() to power the
+ * PCS down.
+ *
+ * To enable the uclass, enable ``CONFIG_PCS``. A PCS driver has its own
+ * Kconfig symbol, for example ``CONFIG_PCS_XPCS``.
+ *
+ * The PCS uclass does not initialise the SerDes or the clocks of the PCS.
+ * They must be ready before pcs_set_config() is called.
+ *
+ * See doc/develop/driver-model/pcs.rst for how to use a PCS from a MAC
+ * driver and how to write a PCS driver.
+ */
+
+struct udevice;
+
+/**
+ * enum pcs_neg_mode - how a PCS negotiates with its link partner
+ * @PCS_NEG_NONE: no negotiation, the mode and speed are fixed
+ * @PCS_NEG_INBAND: the PCS negotiates with the link partner itself, over
+ *	the link.
+ * @PCS_NEG_OUTBAND: negotiation is done somewhere else, for example by an
+ *	external PHY, and the PCS does not take part in it
+ */
+enum pcs_neg_mode {
+	PCS_NEG_NONE = 0,
+	PCS_NEG_INBAND,
+	PCS_NEG_OUTBAND,
+};
+
+/**
+ * struct pcs_config - requested configuration of a PCS
+ * @iface: interface mode to run. This selects the PCS mode, and the speed
+ *	follows from it.
+ * @neg_mode: negotiation to use with @iface. It must be one the PCS
+ *	supports for that interface, otherwise the config is rejected.
+ */
+struct pcs_config {
+	phy_interface_t		iface;
+	enum pcs_neg_mode	neg_mode;
+};
+
+/**
+ * struct pcs_state - state reported by a PCS
+ * @link: the link is up
+ * @an_complete: auto-negotiation has completed. Always false when the mode
+ *	has no auto-negotiation. It does not mean the link is up, so check
+ *	@link as well.
+ * @speed_mbps: speed of the configured mode, 0 if the PCS is not configured
+ *	or is powered down. It is set as soon as the PCS is configured, not
+ *	when the link comes up, so a non-zero value does not mean the link
+ *	is up.
+ *
+ * If the PCS is powered down or not configured all fields stay 0.
+ * If pcs_get_state() returns an error, @link and @an_complete
+ * are not valid and should not be used.
+ */
+struct pcs_state {
+	bool	link;
+	bool	an_complete;
+	int	speed_mbps;
+};
+
+/**
+ * struct pcs_ops - operations provided by a PCS driver
+ *
+ * @set_config: Configure the PCS for the requested interface mode and
+ *	negotiation mode, and start auto-negotiation if the mode uses it.
+ *	Returns 0 on success or a negative error. A request that the driver
+ *	rejects as invalid or unsupported leaves the PCS as it was. If the
+ *	driver fails after it started to program the PCS, the PCS is left
+ *	unconfigured. It can be called again later, including after @disable.
+ * @get_state: Read the link status, auto-negotiation status and speed.
+ *	A negative return value means auto-negotiation failed.
+ * @disable: Stop auto-negotiation and power the PCS down. Calling it again
+ *	has no effect.
+ */
+struct pcs_ops {
+	int (*set_config)(struct udevice *dev, const struct pcs_config *cfg);
+	int (*get_state)(struct udevice *dev, struct pcs_state *state);
+	int (*disable)(struct udevice *dev);
+};
+
+/**
+ * pcs_set_config() - configure a PCS via its driver's set_config op
+ * @dev: PCS device
+ * @cfg: requested interface mode and negotiation mode
+ *
+ * Return: 0 on success, -ENOSYS if the driver has no set_config op,
+ * or a negative error from the driver.
+ */
+int pcs_set_config(struct udevice *dev, const struct pcs_config *cfg);
+
+/**
+ * pcs_get_state() - read the link and auto-negotiation state of a PCS
+ * @dev: PCS device
+ * @state: filled in by the driver, zeroed first
+ *
+ * Return: 0 on success, -ENOSYS if the driver has no get_state op, or a
+ * negative error from the driver. @state is not valid on error.
+ */
+int pcs_get_state(struct udevice *dev, struct pcs_state *state);
+
+/**
+ * pcs_disable() - stop auto-negotiation and power a PCS down
+ * @dev: PCS device
+ *
+ * Return: 0 on success (also if already disabled), -ENOSYS if the driver has
+ * no disable op, or a negative error from the driver.
+ */
+int pcs_disable(struct udevice *dev);
+
+#endif /* __PCS_H */
diff --git a/test/dm/Makefile b/test/dm/Makefile
index 253051eae96..fc25daf8eaf 100644
--- a/test/dm/Makefile
+++ b/test/dm/Makefile
@@ -128,6 +128,7 @@ obj-$(CONFIG_PCI) += pci.o
 obj-$(CONFIG_P2SB) += p2sb.o
 obj-$(CONFIG_PCI_ENDPOINT) += pci_ep.o
 obj-$(CONFIG_PCH) += pch.o
+obj-$(CONFIG_PCS) += pcs.o
 obj-$(CONFIG_PHY) += phy.o
 obj-$(CONFIG_PHY_COMMON_PROPS) += phy_common_props.o
 ifneq ($(CONFIG_PINMUX),)
diff --git a/test/dm/pcs.c b/test/dm/pcs.c
new file mode 100644
index 00000000000..df217d9f67c
--- /dev/null
+++ b/test/dm/pcs.c
@@ -0,0 +1,133 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2026 Marvell International Ltd.
+ *
+ * Tests for the PCS uclass
+ */
+
+#include <dm.h>
+#include <errno.h>
+#include <pcs.h>
+#include <string.h>
+#include <dm/test.h>
+#include <test/ut.h>
+
+/* pcs_get_state() zeroes the state before the driver fills it in */
+static int dm_test_pcs_unconfigured(struct unit_test_state *uts)
+{
+	struct pcs_state state;
+	struct udevice *dev;
+
+	ut_assertok(uclass_get_device_by_name(UCLASS_PCS, "pcs-ops", &dev));
+
+	memset(&state, 0xff, sizeof(state));
+	ut_assertok(pcs_get_state(dev, &state));
+	ut_assert(!state.link);
+	ut_assert(!state.an_complete);
+	ut_asserteq(0, state.speed_mbps);
+
+	return 0;
+}
+
+DM_TEST(dm_test_pcs_unconfigured, UTF_SCAN_PDATA | UTF_SCAN_FDT);
+
+/* The config reaches the driver, and the driver state is passed back */
+static int dm_test_pcs_config(struct unit_test_state *uts)
+{
+	struct pcs_config cfg = {
+		.iface = PHY_INTERFACE_MODE_1000BASEKX,
+		.neg_mode = PCS_NEG_INBAND,
+	};
+	struct pcs_state state;
+	struct udevice *dev;
+
+	ut_assertok(uclass_get_device_by_name(UCLASS_PCS, "pcs-ops", &dev));
+
+	ut_assertok(pcs_set_config(dev, &cfg));
+	ut_assertok(pcs_get_state(dev, &state));
+	ut_assert(state.link);
+	ut_assert(state.an_complete);
+	ut_asserteq(1000, state.speed_mbps);
+
+	cfg.iface = PHY_INTERFACE_MODE_10GBASER;
+	cfg.neg_mode = PCS_NEG_NONE;
+	ut_assertok(pcs_set_config(dev, &cfg));
+	ut_assertok(pcs_get_state(dev, &state));
+	ut_assert(state.link);
+	ut_assert(!state.an_complete);
+	ut_asserteq(10000, state.speed_mbps);
+
+	return 0;
+}
+
+DM_TEST(dm_test_pcs_config, UTF_SCAN_PDATA | UTF_SCAN_FDT);
+
+/* An error from the driver is returned unchanged */
+static int dm_test_pcs_error(struct unit_test_state *uts)
+{
+	struct pcs_config cfg = {
+		.iface = PHY_INTERFACE_MODE_NA,
+		.neg_mode = PCS_NEG_NONE,
+	};
+	struct udevice *dev;
+
+	ut_assertok(uclass_get_device_by_name(UCLASS_PCS, "pcs-ops", &dev));
+
+	ut_asserteq(-EINVAL, pcs_set_config(dev, &cfg));
+
+	return 0;
+}
+
+DM_TEST(dm_test_pcs_error, UTF_SCAN_PDATA | UTF_SCAN_FDT);
+
+/* pcs_disable() reaches the driver */
+static int dm_test_pcs_disable(struct unit_test_state *uts)
+{
+	struct pcs_config cfg = {
+		.iface = PHY_INTERFACE_MODE_10GBASER,
+		.neg_mode = PCS_NEG_NONE,
+	};
+	struct pcs_state state;
+	struct udevice *dev;
+
+	ut_assertok(uclass_get_device_by_name(UCLASS_PCS, "pcs-ops", &dev));
+	ut_assertok(pcs_set_config(dev, &cfg));
+	ut_assertok(pcs_get_state(dev, &state));
+	ut_assert(state.link);
+
+	ut_assertok(pcs_disable(dev));
+	ut_assertok(pcs_get_state(dev, &state));
+	ut_assert(!state.link);
+	ut_asserteq(0, state.speed_mbps);
+
+	return 0;
+}
+
+DM_TEST(dm_test_pcs_disable, UTF_SCAN_PDATA | UTF_SCAN_FDT);
+
+/* A driver without ops gets -ENOSYS, and the state is still zeroed */
+static int dm_test_pcs_noops(struct unit_test_state *uts)
+{
+	struct pcs_config cfg = {
+		.iface = PHY_INTERFACE_MODE_10GBASER,
+		.neg_mode = PCS_NEG_NONE,
+	};
+	struct pcs_state state;
+	struct udevice *dev;
+
+	ut_assertok(uclass_get_device_by_name(UCLASS_PCS, "pcs-noops", &dev));
+
+	ut_asserteq(-ENOSYS, pcs_set_config(dev, &cfg));
+
+	memset(&state, 0xff, sizeof(state));
+	ut_asserteq(-ENOSYS, pcs_get_state(dev, &state));
+	ut_assert(!state.link);
+	ut_assert(!state.an_complete);
+	ut_asserteq(0, state.speed_mbps);
+
+	ut_asserteq(-ENOSYS, pcs_disable(dev));
+
+	return 0;
+}
+
+DM_TEST(dm_test_pcs_noops, UTF_SCAN_PDATA | UTF_SCAN_FDT);

-- 
2.43.0

