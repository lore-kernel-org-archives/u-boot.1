Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F031F606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 05:45:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wk7k/y23;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=adSkkbS4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C468460A86;
	Tue, 15 Dec 2026 05:45:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cRAQLtlBEgCX; Tue, 15 Dec 2026 05:45:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3E6C560A78
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797313545;
	b=jsc+xU3mcRl4R9G5kl31+ZwwauztaP2x/ChUt2jDegGSLIyEqVkz+jOBBmEQB8O3LIJo
	 Lh+i/r8wPIHddOzByUFOMip9KFmHubTjMZuKNTPKLUcIh4tsOHKOwDOHdVXmif6ikviTW
	 i/QC/QIysVU7nQbnooexXa6HKltXlA/5VE6rqwYtd/YpJdW8f6YzcTACc0plnlXMRjtcM
	 9nVKqQgZqSDWg1D4kV0sIV4vrmIjevuMTmuc+S6fbcefsztCJV1W9bS+ZltzHrMqk4yCo
	 Im+NdVuQg686V1olTBVoL0WvEHlj16Vg5qAjRFHqxb2EuJpxvP6jvhavfjIj17XU8aA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797313545;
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
	bh=WZEvPoXw/yWLmW4OXckJf0ib31aEurY0EUGVI2xsMn0=;
	b=YYiHw40INFfGt0Wlc6F/mAz8Qqi5KTKly/GYXA/7JncEY4zyyN86ll0oRXqQGUEelaJF
	 gQYNW8hQPinVUXF9DyyIDxPCo4Fw7iCSXUhJIoM3MBYkyhDv7aXCxPPEUAJEAXNDfMOJf
	 +UQpmOucA5UKnTYvDvxaf+nE4S6tzaL3tynDwS5RVssmZrjOBu89cC9l4CVCFfx7zqPGE
	 z7SBDLE0lKtIv8I7eL0eVMyf5Rrp+a6ufoF2GF2KZJDkr9eNNBGQzU6NzpnRXyPr78c92
	 wgiCe1YQpH1MmQ3UHOxH6+XY9J+ER7GY3pqYOzPBsuYOcomqAL/ZzLXFdWDgFydCeyw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797313545;
	bh=WZEvPoXw/yWLmW4OXckJf0ib31aEurY0EUGVI2xsMn0=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wk7k/y23ZIoBzPuAf+FuM06aqFLHb011nIr6eXySF2mZ8yZAkDnAI8B3FJEkrx8QW
	 MXucLQsTfIWyT12pVH/LXI/gfNaemWEF4r6WThgcQnNhQz+er1fLZ0A2V0n2PKPM6h
	 C+hBCvtnUTNFOB80HxSMEPX1b8afupVn9iE7rJPKpwTyOqx1OOOHiJq42aNFhUY9Yo
	 VETJgfLwd4fPQu/9ED97KqkU+FR6jRKWTEeD0C96/+PENHvdWN9vsPWp66hFtTCC0Q
	 1E8hKHv+oRKaFn1wcKgM/bFPtEMggn1OHMdqXCGL1Nbg5cdYi6bhTFluHJr6mc7i7W
	 X0WbI7p04JQ9w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3E6C560A78;
	Tue, 15 Dec 2026 05:45:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 74BCC1A6
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 05:45:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 66621400AC
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 05:45:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8Urc7JiBDfMQ for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 05:45:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org F28CA4005F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=67.231.148.174
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=67.231.148.174;
 helo=mx0a-0016f401.pphosted.com;
 envelope-from=prvs=3809abfed6=akashn@marvell.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=marvell.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com
 header.a=rsa-sha256 header.s=pfpt0220 header.b=adSkkbS4
Received: from mx0a-0016f401.pphosted.com (mx0a-0016f401.pphosted.com
 [67.231.148.174])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F28CA4005F
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 05:45:41 +0000 (UTC)
Received: from pps.filterd (m0431384.ppops.net [127.0.0.1])
 by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF3InxL3140477; Mon, 14 Dec 2026 21:45:34 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pfpt0220; bh=W
 ZEvPoXw/yWLmW4OXckJf0ib31aEurY0EUGVI2xsMn0=; b=adSkkbS4EgsWK252t
 SqnMg5Ofrrp6virMjWKtt761fTmaK0Xx+ec725HsmNbeo+zLsXF0Qwk/MkVA5T6c
 n6I6KHTE3jivtOZKDr/kfauKh9tZCNr9O7ierR+SNBdy9yJhLa7HZcWObr2EwS7z
 /v6tama6q/1wO9LZT95HnjgbP91npOMM+ORHvtiB0/ygs+LP2JwvjDAtcl7qn4Il
 8gtjQoyZT01UBuYQBmPfOlymFUx0qE5Bk7Fxbc50qylrMEwVDaLzLAtnkI/3eWu0
 6yVrfpHkLfLjoo3sBio2v2oQqVFH2DdO32CFWWKX0ddpRphtLrxkQzOmbQT1mGfw
 e/bcw==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
 by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jjs9cskbs-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 14 Dec 2026 21:45:33 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Mon, 14 Dec 2026 21:45:32 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Mon, 14 Dec 2026 21:45:32 -0800
Received: from [127.0.1.1] (unknown [10.29.36.146])
 by maili.marvell.com (Postfix) with ESMTP id DFA953F709A;
 Mon, 14 Dec 2026 21:45:28 -0800 (PST)
From: Akash Nair <akashn@marvell.com>
Date: Tue, 15 Dec 2026 05:45:12 +0000
Subject: [PATCH v2 4/4] net: dwc_eth_xgmac: Add Marvell MP201 glue
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261215-pcs_mac_glue-v2-4-45e91f62aafc@marvell.com>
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
X-Authority-Analysis: v=2.4 cv=SroFe/O0 c=1 sm=1 tr=0 ts=6b20d3fe cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=l0iWHRpgs5sLHlkKQ1IR:22 a=TtqV-g6YmW1Jfm2GSLaY:22 a=M5GUcnROAAAA:8
 a=abs2YolvKZ53UfjDF-sA:9 a=AEMbQdDaibY3xYKN:21 a=QEXdDO2ut3YA:10
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-GUID: wNWYDk-AoDkp-PO76qduNDJ3zDbaKVBO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyMiBTYWx0ZWRfX6YAMcimt+yyH
 uUG3t25717Xmy0cu2ciJrmn8IPGUC6zHoA/7Snuc89jE8vE2MEwrecvNuxvzgXmuC3jJ3sj9cze
 GWS/nNmCDeujACaO2R3JdNbzdjrotAc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyMiBTYWx0ZWRfX6EGow0VPW5R0
 BsEpN65brDFN/pzERTAi9CEx4ot2x0AbHZ0YvNCXeHTPN6kQjTq2+TvuHlSWN1k1lCQccPyRY/r
 jmAXpdXjiSMWopf2v5ZLm0cepIv/0MLyiyJ8ZjSEG1v9oPMMffirJs0YuPcOImt9IR7lgqDB0QH
 pZ8qVuJXR0G8vvmPGFPXFo6kMoSCpZOGnZ5RF8NmH9kwvyMp9UB2FBWI2wHZmMNy2mS3bI2+UAY
 BBSVY3rSCnIQrj7qKVm4Kng+IJJkScYZFSHBHMGRZLuF2vBbFdYG4prKhv+I9gMc/o5nc9aRlSy
 AObyXlRRbqa/jNWOWZN7mtH4jIyfdL0gdl16OeO/VRtIoWoKD1/ZmONjabZZrP4UvP7orFSDWW0
 ID8RYMPRlAVQdkyaAcz4x0t5zFu/dSaWXw2MsCQOxl7eMTo+9AeVvoeckxds7u57UztCegmS6P7
 ANRwfi3pOlh4P6KRE8A==
X-Proofpoint-ORIG-GUID: wNWYDk-AoDkp-PO76qduNDJ3zDbaKVBO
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

Add glue for the Synopsys DWC XGMAC as integrated in the Ethernet
subsystem of the Marvell MP201. It is enabled with
CONFIG_DWC_ETH_XGMAC_MP201.

The XGMAC is connected on-chip to a Synopsys XPCS and to a SerDes lane.
The glue brings the link up through the PCS uclass for 1000BASE-KX,
10GBASE-R and 10GBASE-KR. There is no MDIO, so the link is always
described by a DT fixed-link node, also on boards where a PHY sits
behind the SerDes.

The SerDes is controlled by the secure firmware, so the glue asks it,
through SiP SMC calls in mp201-smc.c, to change the rate of a lane and
to report its status.

Signed-off-by: Akash Nair <akashn@marvell.com>
---
Changes in v2:
- Capitalise the subject
- Name CONFIG_DWC_ETH_XGMAC_MP201 and the supported modes, and fix the
  description of the SMC calls
---
 drivers/net/Kconfig               |  17 ++
 drivers/net/Makefile              |   2 +
 drivers/net/dwc_eth_xgmac_mp201.c | 576 ++++++++++++++++++++++++++++++++++++++
 drivers/net/dwc_eth_xgmac_mp201.h |  39 +++
 drivers/net/mp201-smc.c           | 106 +++++++
 5 files changed, 740 insertions(+)

diff --git a/drivers/net/Kconfig b/drivers/net/Kconfig
index 82420d6d3cc..48ac3dea720 100644
--- a/drivers/net/Kconfig
+++ b/drivers/net/Kconfig
@@ -208,6 +208,23 @@ config DWC_ETH_XGMAC_SOCFPGA
 	  The Synopsys Designware Ethernet XGMAC IP block with specific
 	  configuration used in Intel SoC FPGA chip.
 
+config DWC_ETH_XGMAC_MP201
+	bool "Synopsys DWC Ethernet XGMAC device support for Marvell MP201"
+	depends on ARM64
+	select DWC_ETH_XGMAC
+	select PHY_FIXED
+	select PCS
+	select PCS_XPCS
+	select ARM_SMCCC
+	help
+	  The Synopsys Designware Ethernet XGMAC IP block as integrated in the
+	  Ethernet subsystem of the Marvell MP201. The XGMAC is connected
+	  on-chip to a Synopsys XPCS and to a COMPHY SerDes lane. The glue
+	  brings the link up through the PCS uclass. There is no MDIO, so the
+	  link is always described by a DT fixed-link node (hence PHY_FIXED),
+	  also on boards where a PHY sits behind the SerDes. The SerDes is
+	  controlled by the secure firmware through SMC calls.
+
 config DRIVER_DM9000
 	bool "Davicom DM9000 controller driver"
 	help
diff --git a/drivers/net/Makefile b/drivers/net/Makefile
index 7bc529375ef..c0d06cbb941 100644
--- a/drivers/net/Makefile
+++ b/drivers/net/Makefile
@@ -30,6 +30,8 @@ obj-$(CONFIG_DWC_ETH_QOS_STM32) += dwc_eth_qos_stm32.o
 obj-$(CONFIG_DWC_ETH_QOS_SUNXI) += dwc_eth_qos_sunxi.o
 obj-$(CONFIG_DWC_ETH_XGMAC) += dwc_eth_xgmac.o
 obj-$(CONFIG_DWC_ETH_XGMAC_SOCFPGA) += dwc_eth_xgmac_socfpga.o
+obj-$(CONFIG_DWC_ETH_XGMAC_MP201) += dwc_eth_xgmac_mp201.o
+obj-$(CONFIG_DWC_ETH_XGMAC_MP201) += mp201-smc.o
 obj-$(CONFIG_E1000) += e1000.o
 obj-$(CONFIG_E1000_SPI) += e1000_spi.o
 obj-$(CONFIG_EEPRO100) += eepro100.o
diff --git a/drivers/net/dwc_eth_xgmac_mp201.c b/drivers/net/dwc_eth_xgmac_mp201.c
new file mode 100644
index 00000000000..718328e17e9
--- /dev/null
+++ b/drivers/net/dwc_eth_xgmac_mp201.c
@@ -0,0 +1,576 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 Marvell International Ltd.
+ *
+ * Marvell MP201 XGMAC platform glue
+ *
+ * This glue initializes the MP201 XGMAC platform and
+ * brings up the XPCS through the PCS driver:
+ *
+ *  1. It prepares the MAC and the PCS through the subsystem register file
+ *     (clock mode and "PHY ready").
+ *  2. It configures the XPCS for the interface mode, through the PCS uclass.
+ *  3. It waits for the PCS link, and checks it against the register file.
+ *  4. It gives the XGMAC a fixed-link PHY with the speed of the mode, so the
+ *     generic XGMAC driver does not need to manage an MDIO PHY.
+ *
+ * Steps 2 and 3 run when the interface is started, the others at probe.
+ */
+
+#include <clk.h>
+#include <dm.h>
+#include <log.h>
+#include <net.h>
+#include <pcs.h>
+#include <phy.h>
+#include <reset.h>
+#include <time.h>
+#include <asm/io.h>
+#include <dm/device_compat.h>
+#include <dm/uclass.h>
+#include <linux/delay.h>
+#include <linux/sizes.h>
+#include "dwc_eth_xgmac.h"
+#include "dwc_eth_xgmac_mp201.h"
+
+#define MP201_ETH_PORT_STRIDE		0x20000
+#define MP201_ETH_RF_OFFSET		0x80000
+
+#define MP201_RF_PORT_STRIDE		0x1000
+
+/* MAC_RF_XGMAC_CFG0 */
+#define MP201_RF_XGMAC_CFG0(n)		(0x0000 + MP201_RF_PORT_STRIDE * (n))
+#define XGMAC_CFG0_MAC_PCS_RESET	BIT(0)	/* 1: hold in reset */
+#define XGMAC_CFG0_BASE_R_CLK_EN	BIT(1)	/* BASE-R clock: 10G and 5G */
+#define XGMAC_CFG0_BASE_2P5G_KX_CLK_EN	BIT(2)	/* 2.5GBASE-KX clock */
+#define XGMAC_CFG0_CLK_MASK		(XGMAC_CFG0_BASE_R_CLK_EN | \
+					 XGMAC_CFG0_BASE_2P5G_KX_CLK_EN)
+
+/* PCS_RF_XSTS0 */
+#define MP201_RF_PCS_XSTS0(n)		(0x4000 + MP201_RF_PORT_STRIDE * (n))
+#define XSTS0_RESET_N			BIT(0)	/* 1: XPCS out of reset */
+#define XSTS0_LINK_STATUS		BIT(1)	/* XPCS link is up */
+#define XSTS0_KR			BIT(2)	/* KR mode is active */
+#define XSTS0_2P5G_MODE			BIT(3)	/* 2.5G GMII */
+#define XSTS0_SGMII_MODE		BIT(4)	/* SGMII or 1000BASE-X */
+#define XSTS0_XGM_2P5G			BIT(5)	/* 2.5G XGMII */
+#define XSTS0_TX_EN			BIT(10)	/* Tx data path enabled */
+#define XSTS0_RX_EN			BIT(11)	/* Rx data path enabled */
+#define XSTS0_SGMII_LINK		BIT(13)	/* Clause 37 link */
+
+/* PCS_RF_XCFG0 */
+#define MP201_RF_PCS_XCFG0(n)		(0x4008 + MP201_RF_PORT_STRIDE * (n))
+#define XCFG0_LOS			BIT(0)	/* loss of signal */
+#define XCFG0_ENERGY_DET		BIT(2)	/* energy detect */
+#define XCFG0_PHY_RDY			BIT(3)	/* PHY ready, gates the data path */
+
+#define MP201_LINK_TMO_MS		1000
+#define MP201_AN_TMO_MS			500
+
+/**
+ * struct mp201_mode - what the glue needs to know about an interface mode
+ * @iface: interface mode
+ * @neg_mode: negotiation to request from the PCS for @iface
+ * @speed_mbps: speed of the mode
+ * @clk_sel: XGMAC_CFG0 clock select bits of the mode
+ * @xsts0_mode: XSTS0 bits of which at least one is set for the mode, 0 for
+ *	no check
+ */
+struct mp201_mode {
+	phy_interface_t iface;
+	enum pcs_neg_mode neg_mode;
+	int speed_mbps;
+	u32 clk_sel;
+	u32 xsts0_mode;
+};
+
+static const struct mp201_mode mp201_modes[] = {
+	{
+		.iface = PHY_INTERFACE_MODE_1000BASEKX,
+		.neg_mode = PCS_NEG_INBAND,
+		.speed_mbps = 1000,
+		.clk_sel = 0,
+		.xsts0_mode = XSTS0_SGMII_MODE,
+	}, {
+		.iface = PHY_INTERFACE_MODE_10GBASER,
+		.neg_mode = PCS_NEG_NONE,
+		.speed_mbps = 10000,
+		.clk_sel = XGMAC_CFG0_BASE_R_CLK_EN,
+		.xsts0_mode = XSTS0_KR,
+	}, {
+		.iface = PHY_INTERFACE_MODE_10GKR,
+		.neg_mode = PCS_NEG_INBAND,
+		.speed_mbps = 10000,
+		.clk_sel = XGMAC_CFG0_BASE_R_CLK_EN,
+		.xsts0_mode = XSTS0_KR,
+	},
+};
+
+/**
+ * struct mp201_port - state of one Ethernet port
+ * @dev: XGMAC device
+ * @pcs: XPCS device of the port
+ * @rf: base of the MISC register file, shared by the four ports
+ * @idx: port number
+ * @lane: COMPHY lane of the port
+ * @mode: interface mode of the port
+ * @probed: the port is up and claimed by a device
+ * @configured: the PCS is configured for @mode and not powered down
+ */
+struct mp201_port {
+	struct udevice *dev;
+	struct udevice *pcs;
+	void __iomem *rf;
+	int idx;
+	int lane;
+	const struct mp201_mode *mode;
+	bool probed;
+	bool configured;
+};
+
+static struct mp201_port mp201_ports[MP201_ETH_MAX_PORTS];
+
+static const struct mp201_mode *mp201_find_mode(phy_interface_t iface)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(mp201_modes); i++) {
+		if (mp201_modes[i].iface == iface)
+			return &mp201_modes[i];
+	}
+
+	return NULL;
+}
+
+static struct mp201_port *mp201_find_port(struct udevice *dev)
+{
+	int i;
+
+	for (i = 0; i < MP201_ETH_MAX_PORTS; i++) {
+		if (mp201_ports[i].dev == dev)
+			return &mp201_ports[i];
+	}
+
+	return NULL;
+}
+
+/* Find another port that is up and uses the same lane or, if set, PCS */
+static struct mp201_port *mp201_find_clash(int idx, int lane,
+					   struct udevice *pcs)
+{
+	int i;
+
+	for (i = 0; i < MP201_ETH_MAX_PORTS; i++) {
+		struct mp201_port *other = &mp201_ports[i];
+
+		if (i == idx || !other->probed)
+			continue;
+
+		if (other->lane == lane || (pcs && other->pcs == pcs))
+			return other;
+	}
+
+	return NULL;
+}
+
+/**
+ * mp201_get_port_idx() - find the port number of an XGMAC
+ * @dev: XGMAC device
+ * @rf_addr: address of the MISC register file
+ *
+ * The register file is at a fixed offset of the start of the subsystem and the
+ * XGMAC of port n is at a fixed offset of n ports from it, so the number
+ * follows from the two addresses.
+ *
+ * Return: the port number, or -EINVAL if @dev is not one of the ports
+ */
+static int mp201_get_port_idx(struct udevice *dev, fdt_addr_t rf_addr)
+{
+	fdt_addr_t mac = dev_read_addr(dev);
+	fdt_addr_t base = rf_addr - MP201_ETH_RF_OFFSET;
+	fdt_addr_t off;
+
+	if (mac == FDT_ADDR_T_NONE || mac < base)
+		return -EINVAL;
+
+	off = mac - base;
+	if (off % MP201_ETH_PORT_STRIDE ||
+	    off / MP201_ETH_PORT_STRIDE >= MP201_ETH_MAX_PORTS)
+		return -EINVAL;
+
+	return off / MP201_ETH_PORT_STRIDE;
+}
+
+/**
+ * mp201_rf_prepare() - get the MAC and the PCS ready for the mode
+ * @port: port to prepare
+ *
+ * The clock mode of the port is selected by the register file. It must change
+ * only while the MAC and the PCS are in reset, so if it is not the one of the
+ * mode the reset is asserted around the change.
+ *
+ * This must be done before the PCS is probed. The reset puts the registers of
+ * the XPCS back to their reset value, and the XPCS driver would not know it.
+ *
+ * Return: 0 on success, -ENODEV if the firmware has not released the reset
+ */
+static int mp201_rf_prepare(struct mp201_port *port)
+{
+	void __iomem *cfg0_reg = port->rf + MP201_RF_XGMAC_CFG0(port->idx);
+	u32 cfg0 = readl(cfg0_reg);
+	u32 want;
+
+	if (cfg0 & XGMAC_CFG0_MAC_PCS_RESET) {
+		dev_err(port->dev, "MAC and PCS are still in reset\n");
+		return -ENODEV;
+	}
+
+	want = (cfg0 & ~XGMAC_CFG0_CLK_MASK) | port->mode->clk_sel;
+	if (want != cfg0) {
+		dev_dbg(port->dev, "clock mode 0x%x -> 0x%x\n",
+			(u32)(cfg0 & XGMAC_CFG0_CLK_MASK), port->mode->clk_sel);
+
+		writel(cfg0 | XGMAC_CFG0_MAC_PCS_RESET, cfg0_reg);
+		udelay(1);
+		writel(want | XGMAC_CFG0_MAC_PCS_RESET, cfg0_reg);
+		udelay(1);
+		writel(want, cfg0_reg);
+	}
+
+	/* Release PHY_RDY and the energy detect, and clear loss of signal */
+	writel(XCFG0_PHY_RDY | XCFG0_ENERGY_DET,
+	       port->rf + MP201_RF_PCS_XCFG0(port->idx));
+
+	return 0;
+}
+
+/**
+ * mp201_rf_check_link() - check the PCS link against the register file
+ * @port: port to check
+ *
+ * Return: 0 if the register file agrees with the PCS, -EIO if it does not
+ */
+static int mp201_rf_check_link(struct mp201_port *port)
+{
+	const struct mp201_mode *mode = port->mode;
+	u32 sts = readl(port->rf + MP201_RF_PCS_XSTS0(port->idx));
+
+	if (!(sts & XSTS0_RESET_N)) {
+		dev_err(port->dev, "XPCS is in reset (xsts0 0x%08x)\n", sts);
+		return -EIO;
+	}
+
+	if (!(sts & XSTS0_LINK_STATUS)) {
+		dev_err(port->dev, "XPCS link is down (xsts0 0x%08x)\n", sts);
+		return -EIO;
+	}
+
+	if (!(sts & XSTS0_TX_EN) || !(sts & XSTS0_RX_EN)) {
+		dev_err(port->dev, "XPCS data path is not enabled (xsts0 0x%08x)\n",
+			sts);
+		return -EIO;
+	}
+
+	if (mode->xsts0_mode && !(sts & mode->xsts0_mode)) {
+		dev_err(port->dev, "XPCS is not in the mode of %s (xsts0 0x%08x, expected one of 0x%x)\n",
+			phy_string_for_interface(mode->iface), sts,
+			mode->xsts0_mode);
+		return -EIO;
+	}
+
+	return 0;
+}
+
+/**
+ * mp201_wait_link() - wait for the PCS link
+ * @port: port to wait for
+ *
+ * The mode that negotiates with the link partner must also complete the
+ * negotiation. A failed negotiation is reported by the PCS as an error.
+ *
+ * Return: 0 when the link is up, -ETIMEDOUT on timeout, or another error
+ */
+static int mp201_wait_link(struct mp201_port *port)
+{
+	bool inband = port->mode->neg_mode == PCS_NEG_INBAND;
+	ulong tmo = MP201_LINK_TMO_MS + (inband ? MP201_AN_TMO_MS : 0);
+	ulong start = get_timer(0);
+	int speed = port->mode->speed_mbps;
+	struct pcs_state state;
+	int ret;
+
+	do {
+		ret = pcs_get_state(port->pcs, &state);
+		if (ret) {
+			dev_err(port->dev, "PCS state failed: %d\n", ret);
+			return ret;
+		}
+
+		if (state.link && (!inband || state.an_complete)) {
+			if (state.speed_mbps != speed) {
+				dev_err(port->dev, "PCS speed %d != %d\n",
+					state.speed_mbps, speed);
+				return -EIO;
+			}
+
+			return 0;
+		}
+
+		udelay(100);
+	} while (get_timer(start) < tmo);
+
+	return -ETIMEDOUT;
+}
+
+/**
+ * mp201_link_up() - configure the PCS if needed and wait for the link
+ * @port: port to bring up
+ *
+ * The PCS is powered down if the link does not come up.
+ *
+ * Return: 0 when the link is up, or a negative error
+ */
+static int mp201_link_up(struct mp201_port *port)
+{
+	const struct mp201_comphy_ops *comphy = mp201_comphy_get_ops();
+	const struct mp201_mode *mode = port->mode;
+	struct pcs_config cfg = {
+		.iface = mode->iface,
+		.neg_mode = mode->neg_mode,
+	};
+	int ret;
+
+	if (!port->configured) {
+		ret = pcs_set_config(port->pcs, &cfg);
+		if (ret) {
+			dev_err(port->dev, "PCS config for %s failed: %d\n",
+				phy_string_for_interface(mode->iface), ret);
+			return ret;
+		}
+
+		port->configured = true;
+	}
+
+	ret = mp201_wait_link(port);
+	if (ret) {
+		dev_err(port->dev, "PCS link is not up for %s: %d (SerDes lane %d status %d)\n",
+			phy_string_for_interface(mode->iface), ret, port->lane,
+			comphy->get_status(port->lane));
+		goto err_pcs_disable;
+	}
+
+	ret = mp201_rf_check_link(port);
+	if (ret)
+		goto err_pcs_disable;
+
+	return 0;
+
+err_pcs_disable:
+	pcs_disable(port->pcs);
+	port->configured = false;
+
+	return ret;
+}
+
+static int mp201_get_pcs(struct udevice *dev, struct udevice **pcs)
+{
+	struct ofnode_phandle_args args;
+	int ret;
+
+	ret = dev_read_phandle_with_args(dev, "pcs-handle", NULL, 0, 0, &args);
+	if (ret) {
+		dev_err(dev, "pcs-handle not found: %d\n", ret);
+		return ret;
+	}
+
+	ret = uclass_get_device_by_ofnode(UCLASS_PCS, args.node, pcs);
+	if (ret)
+		dev_err(dev, "Failed to probe the PCS: %d\n", ret);
+
+	return ret;
+}
+
+static int xgmac_probe_resources_mp201(struct udevice *dev)
+{
+	const struct mp201_comphy_ops *comphy = mp201_comphy_get_ops();
+	struct xgmac_priv *xgmac = dev_get_priv(dev);
+	struct ofnode_phandle_args args;
+	const struct mp201_mode *mode;
+	struct mp201_port *port, *other;
+	struct fixed_link *fl;
+	phy_interface_t iface;
+	fdt_addr_t rf_addr;
+	int idx, lane, ret;
+
+	debug("%s(dev=%p):\n", __func__, dev);
+
+	iface = xgmac->config->interface(dev);
+	mode = mp201_find_mode(iface);
+	if (!mode) {
+		dev_err(dev, "Interface mode %s is not supported\n",
+			phy_string_for_interface(iface));
+		return -EINVAL;
+	}
+
+	ret = dev_read_phandle_with_args(dev, "marvell,eth-ss-rf", NULL, 0, 0,
+					 &args);
+	if (ret) {
+		dev_err(dev, "marvell,eth-ss-rf not found: %d\n", ret);
+		return ret;
+	}
+
+	rf_addr = ofnode_get_addr(args.node);
+	if (rf_addr == FDT_ADDR_T_NONE) {
+		dev_err(dev, "Cannot get the address of the register file\n");
+		return -EINVAL;
+	}
+
+	idx = mp201_get_port_idx(dev, rf_addr);
+	if (idx < 0) {
+		dev_err(dev, "Cannot find the port from the MAC address\n");
+		return idx;
+	}
+
+	lane = dev_read_u32_default(dev, "marvell,comphy-lane", -1);
+	if (lane < 0 || lane >= MP201_ETH_MAX_SD_LANES) {
+		dev_err(dev, "marvell,comphy-lane %d is out of range\n", lane);
+		return -EINVAL;
+	}
+
+	port = &mp201_ports[idx];
+	if (port->probed && port->dev != dev) {
+		dev_err(dev, "Port %d is already in use\n", idx);
+		return -EBUSY;
+	}
+
+	other = mp201_find_clash(idx, lane, NULL);
+	if (other) {
+		dev_err(dev, "SerDes lane %d is already used by port %d\n",
+			lane, other->idx);
+		return -EBUSY;
+	}
+
+	port->dev = dev;
+	port->rf = (void __iomem *)rf_addr;
+	port->idx = idx;
+	port->lane = lane;
+	port->mode = mode;
+	port->configured = false;
+
+	if (dev_read_bool(dev, "marvell,comphy-rerate")) {
+		ret = comphy->rerate(lane, mode->speed_mbps);
+		if (ret) {
+			dev_err(dev, "SerDes rerate to %d Mbps failed: %d\n",
+				mode->speed_mbps, ret);
+			return ret;
+		}
+	}
+
+	ret = mp201_rf_prepare(port);
+	if (ret)
+		return ret;
+
+	ret = mp201_get_pcs(dev, &port->pcs);
+	if (ret)
+		return ret;
+
+	other = mp201_find_clash(idx, lane, port->pcs);
+	if (other) {
+		dev_err(dev, "The PCS is already used by port %d\n",
+			other->idx);
+		return -EBUSY;
+	}
+
+	/* Give the XGMAC a fixed link with the speed of the mode */
+	xgmac->phy = fixed_phy_create(dev_ofnode(dev));
+	if (!xgmac->phy) {
+		dev_err(dev, "fixed_phy_create() failed\n");
+		return -ENOMEM;
+	}
+
+	ret = phy_config(xgmac->phy);
+	if (ret) {
+		dev_err(dev, "Fixed-link phy_config() failed: %d\n", ret);
+		xgmac->phy = NULL;
+		return ret;
+	}
+
+	fl = xgmac->phy->priv;
+	if (fl) {
+		fl->link_speed = mode->speed_mbps;
+		fl->duplex = 1;
+	}
+
+	port->probed = true;
+
+	return 0;
+}
+
+static int xgmac_remove_resources_mp201(struct udevice *dev)
+{
+	struct xgmac_priv *xgmac = dev_get_priv(dev);
+	struct mp201_port *port = mp201_find_port(dev);
+
+	if (port) {
+		/* The PCS may be removed first */
+		if (port->pcs && device_active(port->pcs))
+			pcs_disable(port->pcs);
+
+		port->configured = false;
+		port->probed = false;
+	}
+
+	xgmac->phy = NULL;
+
+	return 0;
+}
+
+static int xgmac_start_resets_mp201(struct udevice *dev)
+{
+	struct xgmac_priv *xgmac = dev_get_priv(dev);
+	struct mp201_port *port = mp201_find_port(dev);
+	int ret;
+
+	if (!port)
+		return -ENODEV;
+
+	ret = mp201_link_up(port);
+	if (ret)
+		return ret;
+
+	setbits_le32(&xgmac->dma_regs->mode, XGMAC_DMA_MODE_SWR);
+
+	return 0;
+}
+
+static int xgmac_get_enetaddr_mp201(struct udevice *dev)
+{
+	/* There is no MAC address in the hardware, it comes from the env */
+	return 0;
+}
+
+static struct xgmac_ops xgmac_mp201_ops = {
+	.xgmac_inval_desc = xgmac_inval_desc_generic,
+	.xgmac_flush_desc = xgmac_flush_desc_generic,
+	.xgmac_inval_buffer = xgmac_inval_buffer_generic,
+	.xgmac_flush_buffer = xgmac_flush_buffer_generic,
+	.xgmac_probe_resources = xgmac_probe_resources_mp201,
+	.xgmac_remove_resources = xgmac_remove_resources_mp201,
+	.xgmac_stop_resets = xgmac_null_ops,
+	.xgmac_start_resets = xgmac_start_resets_mp201,
+	.xgmac_stop_clks = xgmac_null_ops,
+	.xgmac_start_clks = xgmac_null_ops,
+	.xgmac_calibrate_pads = xgmac_null_ops,
+	.xgmac_disable_calibration = xgmac_null_ops,
+	.xgmac_get_enetaddr = xgmac_get_enetaddr_mp201,
+};
+
+struct xgmac_config __maybe_unused xgmac_mp201_config = {
+	.reg_access_always_ok = false,
+	.swr_wait = 50,
+	.config_mac = XGMAC_MAC_RXQ_CTRL0_RXQ0EN_ENABLED_DCB,
+	.config_mac_mdio = 0,
+	.axi_bus_width = XGMAC_AXI_WIDTH_64,
+	.interface = dev_read_phy_mode,
+	.ops = &xgmac_mp201_ops,
+};
diff --git a/drivers/net/dwc_eth_xgmac_mp201.h b/drivers/net/dwc_eth_xgmac_mp201.h
new file mode 100644
index 00000000000..364f93eb58c
--- /dev/null
+++ b/drivers/net/dwc_eth_xgmac_mp201.h
@@ -0,0 +1,39 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ * Copyright (C) 2026 Marvell International Ltd.
+ *
+ * Marvell MP201 Ethernet subsystem: XGMAC platform glue, interfaces to the
+ * other layers
+ */
+
+#ifndef __DWC_ETH_XGMAC_MP201_H
+#define __DWC_ETH_XGMAC_MP201_H
+
+/** Number of Ethernet ports (XGMAC + XPCS pairs) in the subsystem */
+#define MP201_ETH_MAX_PORTS	4
+
+/** Number of COMPHY SerDes lanes that can be given in "marvell,comphy-lane" */
+#define MP201_ETH_MAX_SD_LANES	8
+
+/**
+ * struct mp201_comphy_ops - control of the COMPHY SerDes of a lane
+ *
+ * @rerate: change the line rate of a lane. @speed_mbps is the speed of the
+ *	interface mode (1000, 2500, 5000 or 10000). Returns 0 on success or a
+ *	negative error.
+ * @get_status: read the status of a lane. Returns a negative error, or the
+ *	status value that the firmware reports for the lane.
+ */
+struct mp201_comphy_ops {
+	int (*rerate)(int lane, int speed_mbps);
+	int (*get_status)(int lane);
+};
+
+/**
+ * mp201_comphy_get_ops() - get the COMPHY operations
+ *
+ * Return: the operations of the SMC based COMPHY control
+ */
+const struct mp201_comphy_ops *mp201_comphy_get_ops(void);
+
+#endif /* __DWC_ETH_XGMAC_MP201_H */
diff --git a/drivers/net/mp201-smc.c b/drivers/net/mp201-smc.c
new file mode 100644
index 00000000000..73742c5b063
--- /dev/null
+++ b/drivers/net/mp201-smc.c
@@ -0,0 +1,106 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 Marvell International Ltd.
+ *
+ * Marvell MP201 COMPHY SerDes control through SiP SMC calls
+ *
+ * U-Boot never touches the SerDes registers. The secure firmware (TF-A, EL3)
+ * owns the COMPHY and U-Boot asks it, through the SiP service, to change the
+ * line rate of a lane or to report the status of a lane.
+ *
+ * ABI: x0 = MP201_SIP_CUSTOM_CMD, x1 = sub-command, x2 = physical address of
+ * the parameter struct in non-secure memory. It mirrors the TF-A service.
+ */
+
+#include <linux/arm-smccc.h>
+#include <linux/errno.h>
+#include <linux/types.h>
+#include "dwc_eth_xgmac_mp201.h"
+
+#define MP201_SIP_CUSTOM_CMD			0xC2000D32U
+
+#define MP201_SUBCMD_SPEED_CHANGE_REQUEST	0x1
+#define MP201_SUBCMD_COMPHY_GET_STATUS		0x3
+
+/*
+ * Speed codes of the firmware ABI. They are shared with TF-A and are kept in
+ * its persistent configuration, so the values must never change.
+ */
+#define MP201_SPEED_1G		0U	/* 1.25 Gbps, SGMII, 1000BASE-KX */
+#define MP201_SPEED_2P5G	1U	/* 3.125 Gbps, HS-SGMII, 2.5GBASE-KX */
+#define MP201_SPEED_10G		2U	/* 10.3125 Gbps, 10GBASE-R/KR, USXGMII */
+#define MP201_SPEED_5G		3U	/* 5.15625 Gbps, 5GBASE-R */
+
+/**
+ * struct mp201_speed_parms - parameters of MP201_SUBCMD_SPEED_CHANGE_REQUEST
+ * @lane: COMPHY SerDes lane
+ * @speed: one of MP201_SPEED_*
+ * @mode: interface mode, reserved, set to 0
+ * @reserved: set to 0
+ */
+struct mp201_speed_parms {
+	u32 lane;
+	u32 speed;
+	u32 mode;
+	u32 reserved;
+};
+
+static int mbps_to_abi_speed(int speed_mbps, u32 *abi_speed)
+{
+	switch (speed_mbps) {
+	case 1000:
+		*abi_speed = MP201_SPEED_1G;
+		return 0;
+	case 2500:
+		*abi_speed = MP201_SPEED_2P5G;
+		return 0;
+	case 5000:
+		*abi_speed = MP201_SPEED_5G;
+		return 0;
+	case 10000:
+		*abi_speed = MP201_SPEED_10G;
+		return 0;
+	default:
+		return -EINVAL;
+	}
+}
+
+static int mp201_comphy_smc_rerate(int lane, int speed_mbps)
+{
+	struct mp201_speed_parms parms = { };
+	struct arm_smccc_res res;
+	u32 abi_speed;
+	int ret;
+
+	ret = mbps_to_abi_speed(speed_mbps, &abi_speed);
+	if (ret)
+		return ret;
+
+	parms.lane = lane;
+	parms.speed = abi_speed;
+
+	arm_smccc_smc(MP201_SIP_CUSTOM_CMD, MP201_SUBCMD_SPEED_CHANGE_REQUEST,
+		      (unsigned long)&parms, 0, 0, 0, 0, 0, &res);
+
+	return (int)res.a0;
+}
+
+static int mp201_comphy_smc_get_status(int lane)
+{
+	struct arm_smccc_res res;
+
+	arm_smccc_smc(MP201_SIP_CUSTOM_CMD, MP201_SUBCMD_COMPHY_GET_STATUS,
+		      lane, 0, 0, 0, 0, 0, &res);
+
+	return (int)res.a0;
+}
+
+static const struct mp201_comphy_ops mp201_comphy_smc_ops = {
+	.rerate = mp201_comphy_smc_rerate,
+	.get_status = mp201_comphy_smc_get_status,
+};
+
+const struct mp201_comphy_ops *mp201_comphy_get_ops(void)
+{
+	return &mp201_comphy_smc_ops;
+}

-- 
2.43.0

