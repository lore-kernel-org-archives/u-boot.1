Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 934D9606A322
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 04:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YX/XUoLs;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=D5BpuXDB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 079A560768;
	Wed,  2 Dec 2026 04:40:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G9nDRJVhGUBx; Wed,  2 Dec 2026 04:40:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 58967606E9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796186402;
	b=e8DJrnPtbA9RRDnN1QwicXaPmE8ZX/udUuF2mAdOLYJRyGKsSgIxbdLzuWJDAeN22e0/
	 RxKKpB/DZDl3EZJ9e5QpQwcESnqhwe1uO8FR9jiuhT22Tmgb1j7Q8a1Emr9oIVHilVJDJ
	 B9lkmZL6O1/u0bEcu6M7vjBNMhJJTzdZH7H7m4LF7B55Fbbg/DZiW3PcUvR24D4KPwSko
	 USoqWlovMn0+oOUoBHX2dIKQIGAjjMstkvjpg6R3b1+0aleKShuiA+9NLzn6t4EUA8XcQ
	 Mj1hVc1q0v8JYVR89/TdgeW7YKfm2exlWXvSDS1iqX7xQAPW1pHBMzBlOR1zYq0UV5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796186402;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Duwd5bY1l9BkkN/iGFfi5wnkG/fRugtN5S6PKwwMpTE=;
	b=rQSVdGzN+/nZJZb2brq999KL+o0e+cy+sLnOTVVCfnbLgWesKP8v+ywfkybYYCMGFHCh
	 7TKzfhPfFQGEgx9Zjhrm2nv8dW+GDrxgbOxa/ZkHw+ex5kGCTNlGbP8vweAO4Eg7qu4U1
	 XbZt4jvJgVDgI/9BW+m80dD84SAYgVdFhdcYPwsp412zPeuqcjfuCs3Nk9Dlce4AMBNlw
	 HWEn/cgnfiszkOuOftLakkV1jgkn347+YR9f4HCBKD+meXho5HxF38BYdQpGib6qPmMZc
	 Ixil/Z75iFCzaXLD6V9EGVE4BFS0AbUhbSfgPhyLf79v2m15kdyOrU4PT1FVqxpwiNA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796186402;
	bh=Duwd5bY1l9BkkN/iGFfi5wnkG/fRugtN5S6PKwwMpTE=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YX/XUoLsKNeCxJBuNvFOlGrnZhmI+92v1CcyJJktf3wKy7ZUtdBFQsPVowMdY4E3j
	 OQ79fjH65vPVS0iJgzdXu3nra4QM8naRMIaj+x6/P8CTFuA4IOB6cxA1rRgpYHW1q9
	 HO6LVw2Azs5RwXJJi3IKtlz5BgocZ15f7Bad/4o5MYwiRTrbOR0SyFpZ2Jn5/KH77r
	 GfY5oGNaIBAmUxKqBMONsnkdNIoZL1lXon+U6GN6Ypaq77iA7TWex4BE9CQObsT7RY
	 KZKUnsnWx5ssQl3wE2RbfmVWw3eZ8i4IwTmtZ+6Gg32ZeeLvqQg5Upow7Vu0iEsYV/
	 VszFKr7urtJRw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 58967606E9;
	Wed,  2 Dec 2026 04:40:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B562C2BD
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 04:40:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A6F8840557
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 04:40:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xjid9rSjTQhb for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 04:40:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DBF0940520
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=67.231.148.174
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=67.231.148.174;
 helo=mx0a-0016f401.pphosted.com;
 envelope-from=prvs=379682907d=akashn@marvell.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=marvell.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256
 header.s=pfpt0220 header.b=D5BpuXDB
Received: from mx0a-0016f401.pphosted.com (mx0a-0016f401.pphosted.com
 [67.231.148.174])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DBF0940520
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 04:39:58 +0000 (UTC)
Received: from pps.filterd (m0431384.ppops.net [127.0.0.1])
 by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B24Nf1N1320529; Tue, 1 Dec 2026 20:39:48 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pfpt0220; bh=D
 uwd5bY1l9BkkN/iGFfi5wnkG/fRugtN5S6PKwwMpTE=; b=D5BpuXDBVDrc9sDJJ
 jMy1sW3AR2PVjSj1qoq6LPx/RG24wAPcup04LGRpJUcypmxoO722jUOwIycI8z/w
 Ud/Nk/Mt7ReTTkBkI0Hb8neCeUiUPe8hYpg6hhGJwcg23ZLz/v/toXZ2Rf3TT5KC
 CjIYwsyultAvk/WjszkdASea9yTMFQWv573cLsxGj9Ku/BhlK+Ha4KyuU2tKDKTu
 dJ+Rtt34ymFndePBMmDg21QEoPvz9b9ptbcIlySV9wLNlCHl2kEczAVirIRuiYh7
 k2tTJiisEO/oTfC2Qd4Hx+UD00RjCRaRnpa3lVDrwnrvmZHwozZVPq5KrWGjQtHJ
 kgLKQ==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
 by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4ja74rs94m-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 01 Dec 2026 20:39:48 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Tue, 1 Dec 2026 20:39:47 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Tue, 1 Dec 2026 20:39:46 -0800
Received: from [127.0.1.1] (unknown [10.29.36.146])
 by maili.marvell.com (Postfix) with ESMTP id A42953F7068;
 Tue,  1 Dec 2026 20:39:41 -0800 (PST)
From: Akash Nair <akashn@marvell.com>
Date: Wed, 2 Dec 2026 04:39:30 +0000
Subject: [PATCH RFC 2/2] net: dwc_eth_xgmac: add Marvell MP201 glue
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261202-rfc-mp201-mac-v1-2-7a6be718f52d@marvell.com>
References: <20261202-rfc-mp201-mac-v1-0-7a6be718f52d@marvell.com>
In-Reply-To: <20261202-rfc-mp201-mac-v1-0-7a6be718f52d@marvell.com>
To: <u-boot@lists.u-boot-project.org>
CC: Boon Khai Ng <boon.khai.ng@altera.com>, Jerome Forissier
 <jerome.forissier@arm.com>, Tom Rini <trini@konsulko.com>, David Lechner
 <dlechner@baylibre.com>, Julien Stephan <jstephan@baylibre.com>,
 Johan Jonker <jbx6244@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>, "Maxime
 Chevallier" <maxime.chevallier@bootlin.com>,
 Akash Nair <akashn@marvell.com>,
 Abishake Sivasanmugam <asivasanmuga@marvell.com>, Ratheesh Kannoth
 <rkannoth@marvell.com>, Naveen Mamindlapalli <naveenm@marvell.com>,
 Alice Guo <alice.guo@oss.nxp.com>, Marek Vasut <marek.vasut@mailbox.org>,
 "Peter Robinson" <pbrobinson@gmail.com>, Simon Glass <sjg@chromium.org>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: zVzc-jV22xpbgko470-J1aW-Zt5rvSy3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAxNyBTYWx0ZWRfXyeOMUMQeeT2g
 HpZTSj/MLuDfl7yUMY6coCsfGiSJtcxuG0JvQzFP5etdqMfOcsi+Wc/NtAIp2kEMkk3qxFsjQGV
 wSOZLAf3CqEEewTj1UGpah8zcA3ehq3+RZlN2RwWbjdXxV1AKsRNXWJeaddHKYpD4TB32fK2D4B
 gSYxuFRAx8GXG938ybuckH+fVg3bIY+ZnkS8VrbpVL2Mp8l6ICVKW7tzF3h+2rPT+EDpq4M9f0m
 E4PlnEVdhONrXuPfJT9pcg5brj+yQYp/3STMjLseSg8j7fHz3qK38I4a9UqQ7LCLW62JBs+OrpG
 zfLteEEnoEXSbWCFFoG8uhibsMjuEhYPL3ymTCh4s2vsiL4XMz/kBDZdWyx5KecGuE3l8Te89nT
 aCCCIpMy5ghkBhLJab+oh4pASjCDNgARTVfsOkTHNTOESoIolP9hEjGtIKXIAEhijNDOBX8l6xY
 +ICp6MvQU0fmMf0iXBg==
X-Proofpoint-ORIG-GUID: zVzc-jV22xpbgko470-J1aW-Zt5rvSy3
X-Authority-Analysis: v=2.4 cv=GqXXaU1C c=1 sm=1 tr=0 ts=6b0fa114 cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=l0iWHRpgs5sLHlkKQ1IR:22 a=TtqV-g6YmW1Jfm2GSLaY:22 a=M5GUcnROAAAA:8
 a=PH8ZisecEWpXvbu_2VoA:9 a=NZTS4txTPokY38rv:21 a=QEXdDO2ut3YA:10
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAxNyBTYWx0ZWRfX4zf8IbaZrN1Y
 pf1w8D48khnq+Nr4k6CxmLN9DFyjG24Xgm0CAx1wXa3oeKLppBrZObLtElg8d4J/apnR1LEet0r
 gyEY4uAibOOCAgEBdMOFpG60EWE4R9c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add glue for the Synopsys DWC XGMAC as integrated in the Ethernet
subsystem of the Marvell MP201.

The XGMAC is connected on-chip to a Synopsys XPCS and to a SerDes lane.
The glue brings the link up through the PCS uclass. There
is no MDIO, so the link is always described by a DT fixed-link node,
also on boards where a PHY sits behind the SerDes.

The SerDes is controlled by the secure firmware, so the SERDES lane is
rerated and polled through SiP SMC calls, implemented in mp201-smc.c.

This depends on the PCS uclass and the DesignWare XPCS driver.

Signed-off-by: Akash Nair <akashn@marvell.com>
---
 drivers/net/Kconfig               |  17 ++
 drivers/net/Makefile              |   2 +
 drivers/net/dwc_eth_xgmac_mp201.c | 483 ++++++++++++++++++++++++++++++++++++++
 drivers/net/dwc_eth_xgmac_mp201.h |  39 +++
 drivers/net/mp201-smc.c           | 106 +++++++++
 5 files changed, 647 insertions(+)

diff --git a/drivers/net/Kconfig b/drivers/net/Kconfig
index fdbafc0ad67..5303a39e7bc 100644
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
index 00000000000..8750ac43328
--- /dev/null
+++ b/drivers/net/dwc_eth_xgmac_mp201.c
@@ -0,0 +1,483 @@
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
+ */
+struct mp201_port {
+	struct udevice *dev;
+	struct udevice *pcs;
+	void __iomem *rf;
+	int idx;
+	int lane;
+	const struct mp201_mode *mode;
+	bool probed;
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
+ * Return: 0 when the link is up, -ETIMEDOUT on timeout, or the error of the PCS
+ */
+static int mp201_wait_link(struct mp201_port *port)
+{
+	bool inband = port->mode->neg_mode == PCS_NEG_INBAND;
+	ulong tmo = MP201_LINK_TMO_MS + (inband ? MP201_AN_TMO_MS : 0);
+	ulong start = get_timer(0);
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
+		if (state.link && (!inband || state.an_complete))
+			return 0;
+
+		udelay(100);
+	} while (get_timer(start) < tmo);
+
+	return -ETIMEDOUT;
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
+	struct pcs_config cfg;
+	struct mp201_port *port;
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
+	if (port->probed) {
+		dev_err(dev, "Port %d is already in use\n", idx);
+		return -EBUSY;
+	}
+
+	port->dev = dev;
+	port->rf = (void __iomem *)rf_addr;
+	port->idx = idx;
+	port->lane = lane;
+	port->mode = mode;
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
+	cfg.iface = mode->iface;
+	cfg.neg_mode = mode->neg_mode;
+	ret = pcs_set_config(port->pcs, &cfg);
+	if (ret) {
+		dev_err(dev, "PCS config for %s failed: %d\n",
+			phy_string_for_interface(iface), ret);
+		return ret;
+	}
+
+	ret = mp201_wait_link(port);
+	if (ret) {
+		dev_err(dev, "PCS link is not up for %s: %d (SerDes lane %d status %d)\n",
+			phy_string_for_interface(iface), ret, lane,
+			comphy->get_status(lane));
+		goto err_pcs_disable;
+	}
+
+	ret = mp201_rf_check_link(port);
+	if (ret)
+		goto err_pcs_disable;
+
+	/* Give the XGMAC a fixed link with the speed of the mode */
+	xgmac->phy = fixed_phy_create(dev_ofnode(dev));
+	if (!xgmac->phy) {
+		dev_err(dev, "fixed_phy_create() failed\n");
+		ret = -ENOMEM;
+		goto err_pcs_disable;
+	}
+
+	ret = phy_config(xgmac->phy);
+	if (ret) {
+		dev_err(dev, "Fixed-link phy_config() failed: %d\n", ret);
+		goto err_pcs_disable;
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
+
+err_pcs_disable:
+	pcs_disable(port->pcs);
+	xgmac->phy = NULL;
+
+	return ret;
+}
+
+static int xgmac_remove_resources_mp201(struct udevice *dev)
+{
+	struct xgmac_priv *xgmac = dev_get_priv(dev);
+	int i;
+
+	for (i = 0; i < MP201_ETH_MAX_PORTS; i++) {
+		if (mp201_ports[i].dev == dev)
+			mp201_ports[i].probed = false;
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

